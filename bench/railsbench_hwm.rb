# Loaded with -r by bench/railsbench.rb: prints the process's peak RSS at exit.
# ruby-bench's own MAXRSS needs fiddle, which Ruby 4.1 no longer ships as a
# default gem, so read VmHWM from /proc instead (same on every version).
at_exit do
  hwm = File.read("/proc/self/status")[/^VmHWM:\s+(\d+)/, 1]
  puts format("VMHWM: %.1fMiB", hwm.to_i / 1024.0) if hwm
end
