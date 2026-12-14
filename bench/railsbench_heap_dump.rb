# Loaded with -r by bench/railsbench_heap.rb. At exit (after railsbench's
# timed iterations), runs a full GC and writes:
#   $RAILSBENCH_HEAP_DUMP        ObjectSpace.dump_all (one JSON object per line)
#   $RAILSBENCH_HEAP_DUMP.meta   RSS by mapping kind, GC.stat, GC.stat_heap (Marshal)
at_exit do
  path = ENV["RAILSBENCH_HEAP_DUMP"] or next
  require "objspace"
  GC.start(full_mark: true, immediate_sweep: true)

  maps = Hash.new(0)
  kind = nil
  File.foreach("/proc/self/smaps") do |l|
    if l =~ /\A[0-9a-f]+-[0-9a-f]+ \S+ \S+ \S+ \d+\s*(.*)$/
      n = $1.strip
      kind = if n.empty? then "anon"
             elsif n == "[heap]" then "malloc_heap"
             elsif n.include?("Ruby:GC") then "gc_pages"
             elsif n.start_with?("/") then "files"
             else "other"
             end
    elsif l =~ /\ARss:\s+(\d+)/
      maps[kind] += $1.to_i
    end
  end
  status = File.read("/proc/self/status")
  meta = {
    "ruby" => RUBY_DESCRIPTION,
    "rss_kb" => status[/^VmRSS:\s+(\d+)/, 1].to_i,
    "hwm_kb" => status[/^VmHWM:\s+(\d+)/, 1].to_i,
    "maps_kb" => maps,
    "gc_stat" => GC.stat,
    "gc_stat_heap" => (GC.respond_to?(:stat_heap) ? GC.stat_heap : nil),
  }
  File.binwrite("#{path}.meta", Marshal.dump(meta))
  File.open(path, "w") { |f| ObjectSpace.dump_all(output: f) }
end
