# Average iseq size/instruction count per iseq type for a source tree.
#   ruby iseq_sizes.rb <dir>        (or --rails from inside a Rails app)

require "objspace"
counts = Hash.new(0); sizes = Hash.new(0); insns = Hash.new(0)
walk = lambda do |is|
  a = is.to_a
  t = a[9]
  counts[t] += 1
  sizes[t] += ObjectSpace.memsize_of(is)
  insns[t] += a[13].count { |x| x.is_a?(Array) }
  is.each_child { |c| walk.call(c) }
end
files = ARGV.first == "--rails" ? (require File.expand_path("config/environment", Dir.pwd); Rails.application.eager_load!; $LOADED_FEATURES.grep(/\.rb\z/)) : Dir[File.join(ARGV.first, "**/*.rb")]
files.each { |f| walk.call(RubyVM::InstructionSequence.compile_file(f)) rescue nil }
counts.each { |t, c| puts "%-8s n=%6d avg_bytes=%6d avg_insns=%5.1f" % [t, c, sizes[t] / c, insns[t].to_f / c] }
