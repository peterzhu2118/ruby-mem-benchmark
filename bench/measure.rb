# /proc readers used by boot.rb (portable to Ruby 1.8.7).

def bench_proc_kb(path, keys)
  out = {}
  begin
    File.read(path).each_line do |line|
      k, v = line.split(":", 2)
      out[k] = v.strip.to_i if v && keys.include?(k)
    end
  rescue SystemCallError
  end
  out
end

# RSS of the main thread's [stack] mapping: Ruby 2.1-3.3 pre-touch the whole
# RLIMIT_STACK (reserve_stack() in thread_pthread.c), which inflates RSS by a
# constant ~8 MB that has nothing to do with the heap.
def bench_stack_kb(pid = "self")
  kb = 0
  in_stack = false
  File.read("/proc/#{pid}/smaps").each_line do |line|
    if line =~ /\A[0-9a-f]+-[0-9a-f]+ /
      in_stack = line.include?("[stack]")
    elsif in_stack && line =~ /\ARss:\s+(\d+)/
      kb += $1.to_i
    end
  end
  kb
rescue SystemCallError
  nil
end

