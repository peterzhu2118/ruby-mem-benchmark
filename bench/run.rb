# Runs bench/boot.rb on every Ruby under ../rubies and summarizes memory.
#
#   ruby bench/run.rb [iterations=10] [ruby-name ...]
#
# Each measurement is a fresh process with a scrubbed environment (no
# RUBYOPT / RUBY_GC_* / MALLOC_* tuning). Rubies are interleaved round-robin
# so drift on the machine affects all versions equally. Results go to
# results/raw.jsonl, results/summary.json and results/summary.md.
require "json"

ROOT = File.expand_path("..", File.dirname(__FILE__))
iterations = (ARGV.first =~ /\A\d+\z/ ? ARGV.shift.to_i : 10)
SCRIPT = File.join(ROOT, "bench", "boot.rb")
MODES = %w(baseline app)

def version_key(name)
  return [99] if name == "head"
  name.scan(/\d+/).map(&:to_i)
end

rubies = Dir[File.join(ROOT, "rubies", "*", "bin", "ruby")].map { |p| [File.basename(File.dirname(File.dirname(p))), p] }
rubies.select! { |n, _| ARGV.include?(n) } unless ARGV.empty?
rubies.sort_by! { |n, _| version_key(n) }
abort "no rubies found" if rubies.empty?

ENV_CLEAN = { "PATH" => "/usr/bin:/bin", "HOME" => ENV["HOME"], "LANG" => "C.UTF-8" }

def run_one(ruby_name, ruby, mode)
  args = [ruby]
  args << "--disable-gems" unless ruby_name.start_with?("1.8")
  args << SCRIPT
  args << "--baseline" if mode == "baseline"
  out = IO.popen([ENV_CLEAN, *args, { :unsetenv_others => true, :err => [:child, :out] }], &:read)
  line = out.lines.grep(/\ARESULT /).first or raise "#{ruby_name} #{mode} failed:\n#{out}"
  raise "#{ruby_name} #{mode} reported errors:\n#{out}" if out =~ /^ERROR /
  h = {}
  line.split[1..].each do |kv|
    k, v = kv.split("=", 2)
    h[k] = v =~ /\A-?\d+\z/ ? v.to_i : v
  end
  h.merge("name" => ruby_name, "mode" => mode)
end

Dir.mkdir(File.join(ROOT, "results")) unless Dir.exist?(File.join(ROOT, "results"))
samples = []
File.open(File.join(ROOT, "results", "raw.jsonl"), "w") do |raw|
  iterations.times do |i|
    rubies.each do |name, ruby|
      MODES.each do |mode|
        r = run_one(name, ruby, mode)
        r["iteration"] = i
        raw.puts(JSON.generate(r))
        samples << r
      end
    end
    $stderr.puts "iteration #{i + 1}/#{iterations} done"
  end
end

def median(a)
  s = a.compact.sort
  return nil if s.empty?
  s.size.odd? ? s[s.size / 2] : (s[s.size / 2 - 1] + s[s.size / 2]) / 2.0
end

METRICS = %w(rss_kb rss_nostack_kb stack_kb rss_anon_kb pss_kb hwm_kb boot_ms heap_live_slots slots_total)
summary = rubies.map do |name, ruby|
  row = { "name" => name, "version" => `#{ruby} -v`.strip }
  MODES.each do |mode|
    ss = samples.select { |s| s["name"] == name && s["mode"] == mode }
    METRICS.each do |m|
      vals = ss.map { |s| s[m] }.compact
      next if vals.empty?
      row["#{mode}_#{m}"] = median(vals)
      row["#{mode}_#{m}_min"] = vals.min
      row["#{mode}_#{m}_max"] = vals.max
    end
  end
  row["app_minus_baseline_rss_kb"] = row["app_rss_kb"] - row["baseline_rss_kb"]
  row["app_minus_baseline_nostack_kb"] = row["app_rss_nostack_kb"] - row["baseline_rss_nostack_kb"]
  row
end

head_commit = File.exist?(File.join(ROOT, "build", "head-commit.txt")) ? File.read(File.join(ROOT, "build", "head-commit.txt")).strip : nil
File.write(File.join(ROOT, "results", "summary.json"),
           JSON.pretty_generate("iterations" => iterations, "head_commit" => head_commit,
                                "host" => `uname -srm`.strip, "rubies" => summary))

mb = lambda { |kb| kb ? format("%.1f", kb / 1024.0) : "-" }
md = []
md << "| Ruby | RSS after boot (MB) | min–max | Main stack (MB) | RSS w/o stack (MB) | Peak RSS (MB) | Empty VM (MB) | Empty VM w/o stack (MB) | Boot − empty, w/o stack (MB) | Live slots | Boot (ms) |"
md << "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
summary.each do |r|
  md << "| #{r["name"]} | #{mb[r["app_rss_kb"]]} | #{mb[r["app_rss_kb_min"]]}–#{mb[r["app_rss_kb_max"]]} | #{mb[r["app_stack_kb"]]} | #{mb[r["app_rss_nostack_kb"]]} | #{mb[r["app_hwm_kb"]]} | " \
        "#{mb[r["baseline_rss_kb"]]} | #{mb[r["baseline_rss_nostack_kb"]]} | #{mb[r["app_minus_baseline_nostack_kb"]]} | #{r["app_heap_live_slots"] ? r["app_heap_live_slots"].round : "-"} | #{r["app_boot_ms"].round} |"
end
File.write(File.join(ROOT, "results", "summary.md"), md.join("\n") + "\n")
puts md
