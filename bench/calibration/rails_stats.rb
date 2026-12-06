# Dump heap-shape stats of a booted Rails app (production, eager loaded).
#   cd my_rails_app && RAILS_ENV=production SECRET_KEY_BASE=x bundle exec ruby path/to/rails_stats.rb

require "objspace"
t0 = Process.clock_gettime(Process::CLOCK_MONOTONIC)
require File.expand_path(ENV.fetch("RAILS_APP", ".") + "/config/environment", Dir.pwd)
Rails.application.eager_load!
boot = Process.clock_gettime(Process::CLOCK_MONOTONIC) - t0
4.times { GC.start(full_mark: true, immediate_sweep: true) }
rss = File.read("/proc/self/status")[/VmRSS:\s+(\d+)/, 1].to_i
co = ObjectSpace.count_objects
cs = ObjectSpace.count_objects_size
im = ObjectSpace.count_imemo_objects
fstr = 0; ObjectSpace.each_object(String) { |s| fstr += 1 if s.frozen? }
mods = ObjectSpace.each_object(Module).to_a
classes = mods.count { |m| m.is_a?(Class) }
meths = mods.sum { |m| (m.instance_methods(false) + m.private_instance_methods(false)).size rescue 0 }
smeths = mods.sum { |m| m.singleton_methods(false).size rescue 0 }
consts = mods.sum { |m| m.constants(false).size rescue 0 }
lines = $LOADED_FEATURES.grep(/\.rb\z/).sum { |f| File.foreach(f).count rescue 0 }
bytes = $LOADED_FEATURES.grep(/\.rb\z/).sum { |f| File.size(f) rescue 0 }
ivobjs = 0; ivs = 0
ObjectSpace.each_object(Object) { |o| n = o.instance_variables.size rescue 0; if n > 0; ivobjs += 1; ivs += n; end }
strs = Hash.new(0); fr = 0
ObjectSpace.each_object(String) { |s| fr += 1 if s.frozen? }
procs = ObjectSpace.each_object(Proc).count
h_sizes = []; ObjectSpace.each_object(Hash) { |h| h_sizes << h.size }
a_sizes = []; ObjectSpace.each_object(Array) { |a| a_sizes << a.size }
med = ->(a) { a.sort[a.size/2] }
puts({rss_kb: rss, boot_s: boot.round(2), features: $LOADED_FEATURES.size, rb_lines: lines, rb_bytes: bytes,
  modules: mods.size, classes: classes, inst_methods: meths, singleton_methods: smeths, constants: consts,
  objs_with_ivars: ivobjs, ivars: ivs, frozen_strings: fstr, procs: procs,
  hash_count: h_sizes.size, hash_med: med[h_sizes], hash_mean: (h_sizes.sum.to_f/h_sizes.size).round(1),
  array_count: a_sizes.size, array_med: med[a_sizes], array_mean: (a_sizes.sum.to_f/a_sizes.size).round(1),
  symbols: Symbol.all_symbols.size,
  memsize_all_mb: (ObjectSpace.memsize_of_all/1048576.0).round(1),
  gc: GC.stat.slice(:heap_live_slots, :heap_available_slots, :count, :malloc_increase_bytes, :oldmalloc_increase_bytes)}.inspect)
puts co.select { |k, v| v > 1000 }.inspect
puts cs.select { |k, v| v > 100_000 }.transform_values { |v| (v/1048576.0).round(1) }.inspect
puts im.select { |k, v| v > 100 }.inspect
