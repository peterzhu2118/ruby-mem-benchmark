# Synthetic Rails-boot memory benchmark.
#
#   ruby --disable-gems bench/boot.rb             # boot the app, then measure
#   ruby --disable-gems bench/boot.rb --baseline  # measure an empty interpreter
#   ruby --disable-gems bench/boot.rb --detail    # also print object/imemo counts
#
# Boots the app (see app_boot.rb), then runs a few full GCs and reports
# memory of the single booted process from /proc.
#
# Runs unmodified on Ruby 1.8.7 .. ruby-head: no stdlib, no extensions.

BENCH_T0 = Time.now
BENCH_ROOT = File.expand_path(File.dirname(__FILE__))
APP_ROOT = File.join(BENCH_ROOT, "generated")
MODE = ARGV.include?("--baseline") ? "baseline" : "app"
require File.join(BENCH_ROOT, "measure")

unless MODE == "baseline"
  require File.join(BENCH_ROOT, "app_boot")
end

BOOT_SECONDS = Time.now - BENCH_T0

# Settle the heap the way a preforking server does before forking workers.
4.times { GC.start }

stack_kb = bench_stack_kb
status = bench_proc_kb("/proc/self/status", %w(VmRSS VmHWM RssAnon RssFile VmData))
rollup = bench_proc_kb("/proc/self/smaps_rollup", %w(Pss Pss_Anon Private_Dirty))

result = []
result << ["mode", MODE]
result << ["ruby", RUBY_VERSION]
result << ["rss_kb", status["VmRSS"]]
result << ["hwm_kb", status["VmHWM"]]
result << ["rss_anon_kb", status["RssAnon"]]
result << ["rss_file_kb", status["RssFile"]]
result << ["stack_kb", stack_kb]
result << ["rss_nostack_kb", status["VmRSS"] - stack_kb.to_i]
result << ["pss_kb", rollup["Pss"]]
result << ["private_dirty_kb", rollup["Private_Dirty"]]
result << ["boot_ms", (BOOT_SECONDS * 1000).round]
result << ["loaded_features", $LOADED_FEATURES.size]

# Work counters: identical on every Ruby, proving each one did the same boot.
if MODE == "app"
  app = Minirails.application
  leaves = 0
  count_leaves = lambda { |h| h.each_value { |v| v.is_a?(Hash) ? count_leaves.call(v) : leaves += 1 } }
  Minirails::I18n.translations.each_value { |t| count_leaves.call(t) }
  result << ["routes", app.routes.routes.size]
  result << ["initializers", app.initializers_run.size]
  result << ["app_constants", app.autoloaders.size]
  result << ["tables", Minirails::Model::Base.schema_cache.columns.size]
  result << ["locale_files", Minirails::I18n.load_path.size]
  result << ["i18n_leaves", leaves]
  result << ["middlewares", app.middleware.middlewares.size]
end

if GC.respond_to?(:stat)
  st = GC.stat
  live = st[:heap_live_slots] || st[:heap_live_slot] || st[:heap_live_num]
  pages = st[:heap_allocated_pages] || st[:heap_used] || st[:heap_eden_pages]
  result << ["heap_live_slots", live] if live
  result << ["heap_pages", pages] if pages
  result << ["gc_count", st[:count]]
end

if defined?(ObjectSpace.count_objects)
  co = ObjectSpace.count_objects
  result << ["slots_total", co[:TOTAL]]
  result << ["slots_free", co[:FREE]]
end

puts "RESULT " + result.map { |k, v| "#{k}=#{v}" }.join(" ")

if ARGV.include?("--detail")
  if defined?(ObjectSpace.count_objects)
    puts "OBJECTS " + ObjectSpace.count_objects.map { |k, v| "#{k}=#{v}" }.join(" ")
  end
  mods = 0
  meths = 0
  ObjectSpace.each_object(Module) do |m|
    mods += 1
    meths += m.instance_methods(false).size + m.private_instance_methods(false).size
  end
  puts "MODULES modules=#{mods} instance_methods=#{meths}"
  begin
    require "objspace"
    if ObjectSpace.respond_to?(:count_imemo_objects)
      puts "IMEMO " + ObjectSpace.count_imemo_objects.map { |k, v| "#{k}=#{v}" }.join(" ")
    end
    if ObjectSpace.respond_to?(:count_objects_size)
      puts "SIZES_MB " + ObjectSpace.count_objects_size.map { |k, v| "#{k}=#{(v / 1048576.0 * 10).round / 10.0}" }.join(" ")
    end
  rescue LoadError
  end
end
