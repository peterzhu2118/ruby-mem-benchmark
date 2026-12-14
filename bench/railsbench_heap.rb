# Breaks down railsbench's heap by object type, comparing Ruby 4.0 and 4.1.
#
#   ruby bench/railsbench_heap.rb [ruby-name | name=/path/to/ruby ...]   # default: 4.0.10 4.1.0-preview2
#
# Runs ruby-bench's railsbench once per Ruby with
# bench/railsbench_heap_dump.rb preloaded, which dumps the heap at exit, after
# the benchmark and a full GC. For every type (IMEMO split by subtype) it sums
# the object count, GC slot bytes and malloc bytes (memsize minus slot size),
# and writes results/railsbench/heap.{json,md} ($HEAP_OUT overrides "heap").
#
# Caveat: memsize accounting is not identical across versions (for example
# 4.1 counts method definitions in imemo_ment and fixed double counting of
# Regexps), so per-type malloc numbers are estimates; slot bytes are exact.
require "json"

ROOT = File.expand_path("..", File.dirname(__FILE__))
RUBY_BENCH = File.join(ROOT, "build", "ruby-bench")
OUT = File.join(ROOT, "results", "railsbench")
TMP = File.join(OUT, "tmp")
HEAP_OUT = ENV.fetch("HEAP_OUT", "heap")  # output file name under results/railsbench/
abort "run bench/railsbench.rb first to set up #{RUBY_BENCH}" unless File.directory?(RUBY_BENCH)

def version_key(name)
  name.scan(/\d+/).map(&:to_i)
end

rubies = Dir[File.join(ROOT, "rubies", "*", "bin", "ruby")].map { |p| [File.basename(File.dirname(File.dirname(p))), p] }
rubies.select! { |n, _| (version_key(n) <=> [3, 2]) >= 0 }
wanted = ARGV.empty? ? %w(4.0.10 4.1.0-preview2) : ARGV
# "name=/path/to/bin/ruby" runs a Ruby that is not under rubies/.
extra = wanted.grep(/=/).map { |w| w.split("=", 2) }
rubies.select! { |n, _| wanted.include?(n) }
rubies.concat(extra)
rubies.sort_by! { |n, _| version_key(n) }
Dir.mkdir(OUT) unless File.directory?(OUT)
Dir.mkdir(TMP) unless File.directory?(TMP)

def type_key(o)
  o["type"] == "IMEMO" ? "IMEMO:#{o["imemo_type"]}" : o["type"]
end

results = {}
rubies.each do |name, ruby|
  dump = File.join(TMP, "heap-#{name}.jsonl")
  env = { "PATH" => "#{File.dirname(ruby)}:/usr/bin:/bin", "HOME" => ENV["HOME"], "LANG" => "C.UTF-8",
          "OUT_CSV_PATH" => File.join(TMP, "#{name}.csv"), "RAILSBENCH_HEAP_DUMP" => dump }
  pre = File.join(ROOT, "bench", "railsbench_heap_dump.rb")
  bench = File.join(RUBY_BENCH, "benchmarks", "railsbench", "benchmark.rb")
  out = IO.popen([env, ruby, "-r#{pre}", bench, { :unsetenv_others => true, :err => [:child, :out] }], &:read)
  raise "#{name}: no heap dump\n#{out}" unless File.exist?(dump)

  types = Hash.new { |h, k| h[k] = { "count" => 0, "slot_bytes" => 0, "malloc_bytes" => 0, "slot_sizes" => Hash.new(0) } }
  data = Hash.new { |h, k| h[k] = { "count" => 0, "bytes" => 0 } }
  File.foreach(dump) do |line|
    o = JSON.parse(line)
    next if o["type"] == "ROOT" || o["type"] == "SHAPE"
    slot = o["slot_size"] || 40
    t = types[type_key(o)]
    t["count"] += 1
    t["slot_bytes"] += slot
    t["slot_sizes"][slot] += 1
    t["malloc_bytes"] += [o["memsize"].to_i - slot, 0].max
    if o["type"] == "DATA"
      d = data[o["struct"] || "(untyped)"]
      d["count"] += 1
      d["bytes"] += o["memsize"].to_i
    end
  end
  meta = Marshal.load(File.binread("#{dump}.meta"))
  # GC heap pages are 64 KiB on every version measured here (3.2+).
  gc_heap_bytes = meta["gc_stat"][:heap_allocated_pages].to_i * 65536
  live_slot_bytes = types.values.sum { |t| t["slot_bytes"] }
  results[name] = { "ruby" => meta["ruby"], "rss_kb" => meta["rss_kb"], "hwm_kb" => meta["hwm_kb"],
                    "maps_kb" => meta["maps_kb"], "gc_heap_bytes" => gc_heap_bytes,
                    "empty_slot_bytes" => gc_heap_bytes - live_slot_bytes, "data_structs" => data,
                    "heap_pages" => meta["gc_stat"][:heap_allocated_pages], "types" => types }
  File.delete(dump, "#{dump}.meta")
  $stderr.puts "#{name}: RSS #{meta["rss_kb"] / 1024} MB, #{types.values.sum { |t| t["count"] }} objects"
end

File.write(File.join(OUT, "#{HEAP_OUT}.json"), JSON.pretty_generate(results))

# Report: MB per type (slots + malloc), per version, sorted by size on the first.
names = results.keys
mb = lambda { |b| format("%.1f", b / 1048576.0) }
total = lambda { |t| t ? t["slot_bytes"] + t["malloc_bytes"] : 0 }
all_types = names.flat_map { |n| results[n]["types"].keys }.uniq
all_types.sort_by! { |k| -names.map { |n| total.call(results[n]["types"][k]) }.max }

md = []
md << "Memory by object type after railsbench (GC slots + malloc, MB)."
md << ""
md << "| Type | " + names.join(" | ") + " | #{names[-1]} − #{names[-2]} |"
md << "|---|" + names.map { "---:" }.join("|") + "|---:|"
shown = all_types.select { |k| names.map { |n| total.call(results[n]["types"][k]) }.max >= 0.1 * 1048576 }
shown.each do |k|
  vals = names.map { |n| total.call(results[n]["types"][k]) }
  md << "| #{k} | " + vals.map { |v| mb.call(v) }.join(" | ") + " | #{format("%+.1f", (vals[-1] - vals[-2]) / 1048576.0)} |"
end
others = all_types - shown
vals = names.map { |n| others.sum { |k| total.call(results[n]["types"][k]) } }
md << "| other types | " + vals.map { |v| mb.call(v) }.join(" | ") + " | #{format("%+.1f", (vals[-1] - vals[-2]) / 1048576.0)} |"
vals = names.map { |n| results[n]["types"].values.sum { |t| total.call(t) } }
md << "| **all objects** | " + vals.map { |v| "**#{mb.call(v)}**" }.join(" | ") + " | **#{format("%+.1f", (vals[-1] - vals[-2]) / 1048576.0)}** |"
md << ""
md << "Where the RSS is (MB). GC heap = allocated pages x 64 KiB; empty GC slots is the part"
md << "of it not holding a live object. malloc = the rest of the anonymous memory."
md << ""
md << "| | " + names.join(" | ") + " | #{names[-1]} − #{names[-2]} |"
md << "|---|" + names.map { "---:" }.join("|") + "|---:|"
rows = {
  "live objects (slots + malloc)" => names.map { |n| results[n]["types"].values.sum { |t| total.call(t) } },
  "empty GC slots" => names.map { |n| results[n]["empty_slot_bytes"] },
  "GC heap total" => names.map { |n| results[n]["gc_heap_bytes"] },
  "malloc heap ([heap] mapping)" => names.map { |n| results[n]["maps_kb"]["malloc_heap"].to_i * 1024 },
  "files (binary, libraries)" => names.map { |n| results[n]["maps_kb"]["files"].to_i * 1024 },
  "RSS" => names.map { |n| results[n]["rss_kb"] * 1024 },
}
rows.each do |label, vals|
  md << "| #{label} | " + vals.map { |v| mb.call(v) }.join(" | ") + " | #{format("%+.1f", (vals[-1] - vals[-2]) / 1048576.0)} |"
end
md << ""
md << "DATA objects by struct (memsize, MB), top entries."
md << ""
md << "| struct | " + names.join(" | ") + " |"
md << "|---|" + names.map { "---:" }.join("|") + "|"
structs = names.flat_map { |n| results[n]["data_structs"].keys }.uniq
structs.sort_by! { |k| -names.map { |n| (results[n]["data_structs"][k] || {})["bytes"].to_i }.max }
structs.first(10).each do |k|
  md << "| #{k} | " + names.map { |n| mb.call((results[n]["data_structs"][k] || {})["bytes"].to_i) }.join(" | ") + " |"
end
File.write(File.join(OUT, "#{HEAP_OUT}.md"), md.join("\n") + "\n")
puts md
