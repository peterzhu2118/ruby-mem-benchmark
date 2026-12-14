# Runs ruby-bench's railsbench (a small SQLite-backed Rails 8.1 app serving
# HTML and JSON routes) on every Ruby under ../rubies that it supports, and
# summarizes memory.
#
#   ruby bench/railsbench.rb [iterations=5] [ruby-name ...]
#
# railsbench needs Rails 8.1, so only Ruby >= 3.2 is run. ruby-bench is cloned
# into build/ruby-bench at a pinned commit; each Ruby installs the app's gems
# into its own gem directory on first use (the harness runs `bundle install`).
#
# Reported per run, by ruby-bench's default harness:
#   rss     RSS after the timed iterations and a full GC (/proc smaps_rollup)
#   time    average time of the non-warmup iterations (2000 requests each)
# and, by bench/railsbench_hwm.rb loaded with -r:
#   hwm     peak RSS of the process (VmHWM)
#
# Rubies are interleaved round-robin. Results go to results/railsbench/.
require "json"

ROOT = File.expand_path("..", File.dirname(__FILE__))
RUBY_BENCH = File.join(ROOT, "build", "ruby-bench")
RUBY_BENCH_REPO = "https://github.com/ruby/ruby-bench.git"
RUBY_BENCH_COMMIT = "43d41e2"
MIN_VERSION = [3, 2]
OUT = File.join(ROOT, "results", "railsbench")

iterations = (ARGV.first =~ /\A\d+\z/ ? ARGV.shift.to_i : 5)

unless File.directory?(RUBY_BENCH)
  system("git", "clone", "-q", RUBY_BENCH_REPO, RUBY_BENCH) or abort "clone failed"
end
system("git", "-C", RUBY_BENCH, "fetch", "-q", "origin")
system("git", "-C", RUBY_BENCH, "checkout", "-q", RUBY_BENCH_COMMIT) or abort "checkout of #{RUBY_BENCH_COMMIT} failed"

def version_key(name)
  name.scan(/\d+/).map(&:to_i)
end

rubies = Dir[File.join(ROOT, "rubies", "*", "bin", "ruby")].map { |p| [File.basename(File.dirname(File.dirname(p))), p] }
rubies.select! { |n, _| (version_key(n) <=> MIN_VERSION) >= 0 }
rubies.select! { |n, _| ARGV.include?(n) } unless ARGV.empty?
rubies.sort_by! { |n, _| version_key(n) }
abort "no rubies found" if rubies.empty?

def run_one(name, ruby)
  env = { "PATH" => "#{File.dirname(ruby)}:/usr/bin:/bin", "HOME" => ENV["HOME"], "LANG" => "C.UTF-8",
          "OUT_CSV_PATH" => File.join(OUT, "tmp", "#{name}.csv") }
  hwm = File.join(ROOT, "bench", "railsbench_hwm.rb")
  bench = File.join(RUBY_BENCH, "benchmarks", "railsbench", "benchmark.rb")
  out = IO.popen([env, ruby, "-r#{hwm}", bench, { :unsetenv_others => true, :err => [:child, :out] }], &:read)
  rss = out[/^RSS: ([\d.]+)MiB/, 1] or raise "#{name}: no RSS in output:\n#{out}"
  {
    "name" => name,
    "rss_mib" => rss.to_f,
    "hwm_mib" => out[/^VMHWM: ([\d.]+)MiB/, 1].to_f,
    "time_ms" => out[/non-warmup iters: (\d+)ms/, 1].to_i,
    "description" => out[/^ruby \d.*$/],
  }
end

Dir.mkdir(OUT) unless File.directory?(OUT)
samples = []
File.open(File.join(OUT, "raw.jsonl"), "w") do |raw|
  iterations.times do |i|
    rubies.each do |name, ruby|
      r = run_one(name, ruby)
      r["iteration"] = i
      raw.puts(JSON.generate(r))
      raw.flush
      samples << r
    end
    $stderr.puts "iteration #{i + 1}/#{iterations} done"
  end
end

def median(a)
  s = a.sort
  s.size.odd? ? s[s.size / 2] : (s[s.size / 2 - 1] + s[s.size / 2]) / 2.0
end

def stddev(a)
  return 0.0 if a.size < 2
  m = a.sum / a.size
  Math.sqrt(a.map { |x| (x - m)**2 }.sum / (a.size - 1))
end

summary = rubies.map do |name, _|
  ss = samples.select { |s| s["name"] == name }
  row = { "name" => name, "description" => ss.first["description"], "runs" => ss.size }
  %w(rss_mib hwm_mib time_ms).each do |k|
    vals = ss.map { |s| s[k] }
    row[k] = median(vals)
    row["#{k}_sd"] = stddev(vals.map(&:to_f))
  end
  row
end

File.write(File.join(OUT, "summary.json"),
           JSON.pretty_generate("iterations" => iterations, "ruby_bench_commit" => RUBY_BENCH_COMMIT, "rubies" => summary))
md = ["| Ruby | RSS after run (MiB) | Peak RSS (MiB) | Time per iteration (ms) |", "|---|---:|---:|---:|"]
summary.each do |r|
  md << format("| %s | %.1f ± %.2f | %.1f ± %.2f | %d ± %d |", r["name"], r["rss_mib"], r["rss_mib_sd"],
               r["hwm_mib"], r["hwm_mib_sd"], r["time_ms"], r["time_ms_sd"].round)
end
File.write(File.join(OUT, "summary.md"), md.join("\n") + "\n")
puts md
