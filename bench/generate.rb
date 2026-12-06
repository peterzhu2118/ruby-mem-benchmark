# Generates the synthetic "Rails app" that bench/boot.rb loads.
#
#   ruby bench/generate.rb            # writes bench/generated/
#
# Output is fully deterministic (own LCG, no Random), so every Ruby version
# loads byte-identical code. The *generated* code is restricted to syntax
# that Ruby 1.8.7 through ruby-head all accept.
#
# Shape targets come from a freshly generated Rails 8.1 app booted in
# production mode with eager loading (see README.md, "Calibration").
require "fileutils"

OUT = File.expand_path("generated", File.dirname(__FILE__))

SCALE = {
  :gems                => 42,    # framework gems (incl. "core" ones)
  :framework_files     => 1850,  # files across all gems
  :models              => 90,
  :controllers         => 70,
  :helpers             => 30,
  :jobs                => 25,
  :mailers             => 12,
  :services            => 60,
  :locale_leaves       => 1400,
  :middlewares         => 26,
}

# ------------------------------------------------------------------ RNG
class LCG
  def initialize(seed)
    @s = seed & 0xffffffff
  end

  def next_int
    @s = (@s * 1103515245 + 12345) & 0x7fffffff
  end

  def rand(n)
    next_int % n
  end

  def chance(pct)
    rand(1000) < (pct * 10).to_i
  end

  def pick(arr)
    arr[rand(arr.size)]
  end

  def range(lo, hi)
    lo + rand(hi - lo + 1)
  end

  # Skewed toward small values: most Rails methods are tiny.
  def skewed(lo, hi)
    a = range(lo, hi)
    b = range(lo, hi)
    a < b ? a : b
  end
end

R = LCG.new(20251225)

WORDS = %w(
  account action active adapter address after agent alias allow analyze api app
  apply argument array asset assign association attach attribute auth autoload
  backend base batch before belongs binding blob block body boot buffer build
  bulk cache call callback cancel capture cast change channel check child class
  clean clear client close code collection column commit compile complete
  component compute concern condition config connection constant content context
  controller convert cookie copy count create credential current cursor data
  database date debug decode default define delegate delete dependency deploy
  describe destroy detect digest direct dirty dispatch display document domain
  draft driver dump dup each eager element email encode encrypt engine entry
  enum env error escape evaluate event except execute exist expand expire
  export extend extension extract fetch field file filter find finish first
  flash flush form format fragment frame freeze generate global group handle
  handler hash header helper hook host html identity image import include
  index inflect info initialize input insert inspect instance integer interval
  invoke item job join json key kind label last layout lazy length level limit
  line link list listener load local lock log logger lookup mail manager map
  mark match memory merge message meta method middleware migration mime mode
  model module monitor mount name namespace negotiate nested node normalize
  notification notify null number object observer offset option order origin
  output owner package page param parent parse part partial path pattern
  payload perform permit persist pipeline plain plugin policy pool port prepare
  preload presence primary print process producer profile progress prompt
  proxy publish query queue quote range raw read reader record redirect
  reference reflection register relation reload remote remove render replace
  report request require reset resolve resource response result retry return
  reverse role root route row rule run runtime safe sanitize save scheme schema
  scope script search secret section secure select send serialize server
  service session set setting setup shard signal signature size skip slice
  source sql stack stage start state statement status storage store strategy
  stream strict string strip structure style subscribe subscriber suffix
  summary support symbol sync table tag target task template test text thread
  throttle time timeout token track transaction transform translate tree
  trigger type unique unit update upload url user validate validator value
  variant version view visit wait warn watch worker wrap write writer yield zone
)

# Ruby keywords can't be locals/method names.
WORDS.reject! { |w| %w(alias class module return yield retry).include?(w) }

# Names that must never be (re)defined by generated code, because the boot
# DSL or the VM calls them on classes/modules (include, name, send, new...).
# Collected from this Ruby plus names that only exist on older Rubies.
require File.expand_path("framework/minirails", File.dirname(__FILE__))
RESERVED = {}
[Object.new, Module.new, Class.new, Minirails::Model::Base, Minirails::Controller::Base,
 Minirails::Railtie, Minirails::OrderedOptions.new].each do |o|
  (o.methods + o.private_methods).each { |m| RESERVED[m.to_s] = true }
end
[Module, Class, Kernel, Minirails::Concern, Minirails::ModuleExt, Minirails::ClassExt,
 Minirails::Callbacks, Minirails::Callbacks::ClassMethods,
 Minirails::Model::Base, Minirails::Controller::Base].each do |m|
  (m.instance_methods + m.private_instance_methods).each { |x| RESERVED[x.to_s] = true }
end
%w(type id to_a taint untaint tainted? trust untrust untrusted? included
   append_features extended inherited method_added const_missing ClassMethods
   initialize initialize_copy params table_name abstract
   index show new edit create update destroy authenticate set_locale
   load_context track_request render_bad_request
   ).each { |m| RESERVED[m] = true }

def free_name?(n)
  !RESERVED[n] && !RESERVED[n + "="] && !RESERVED[n + "?"]
end

def camel(words)
  words.map { |w| w.capitalize }.join
end

def ident(nwords = nil)
  n = nwords || R.skewed(1, 3)
  (1..n).map { R.pick(WORDS) }.join("_")
end

# Shared pools so names repeat across classes, as they do in real code.
METHOD_POOL = (1..9000).map { ident }.uniq.select { |n| free_name?(n) }
IVAR_POOL   = (1..2500).map { ident(R.range(1, 2)) }.uniq.select { |n| free_name?(n) }
LOCAL_POOL  = (1..600).map { ident(R.range(1, 2)) }.uniq.select { |n| free_name?(n) }
SYM_POOL    = (1..3000).map { ident(R.range(1, 2)) }.uniq.select { |n| free_name?(n) }
SAFE_WORDS  = WORDS.select { |n| free_name?(n) }
CLASSY      = (1..6000).map { camel((1..R.skewed(1, 3)).map { R.pick(WORDS) }) }.uniq

def method_name
  m = R.pick(METHOD_POOL)
  case R.rand(20)
  when 0 then m + "?"
  when 1 then m + "!"
  else m
  end
end

def sentence(min = 2, max = 8)
  (1..R.range(min, max)).map { R.pick(WORDS) }.join(" ")
end

# ------------------------------------------------------- code generator
# Generates method bodies from statement templates. `scope` tracks the
# locals that are visible, so generated code always parses.
class BodyGen
  attr_reader :out

  def initialize(ctx)
    @ctx = ctx # { :ivars, :methods, :consts, :errors }
  end

  def local(scope)
    R.pick(scope)
  end

  def recv(scope)
    case R.rand(4)
    when 0 then "@#{R.pick(@ctx[:ivars])}"
    when 1 then R.pick(@ctx[:methods])
    else scope.empty? ? "self" : local(scope)
    end
  end

  def literal
    case R.rand(9)
    when 0, 1 then "\"#{sentence(1, 4)}\""
    when 2 then ":#{R.pick(SYM_POOL)}"
    when 3 then R.range(0, 4096).to_s
    when 4 then "nil"
    when 5 then "true"
    when 6 then "false"
    when 7 then "\"#{R.pick(WORDS)}\""
    else "\"#{R.pick(WORDS)}_#{R.pick(WORDS)}\""
    end
  end

  def args(scope, max = 2)
    (1..R.rand(max + 1)).map { simple(scope) }.join(", ")
  end

  def simple(scope)
    case R.rand(6)
    when 0, 1 then scope.empty? ? literal : local(scope)
    when 2 then "@#{R.pick(@ctx[:ivars])}"
    else literal
    end
  end

  def expr(scope, depth = 0)
    return simple(scope) if depth > 1
    case R.rand(16) == 8 && R.chance(50) ? 3 : nil
    when 3 then return "#{recv(scope)}.#{method_name}(#{args(scope)})"
    end
    case R.rand(16)
    when 0, 1, 2 then simple(scope)
    when 3, 4, 5 then "#{recv(scope)}.#{method_name}(#{args(scope)})"
    when 6 then "#{R.pick(@ctx[:methods])}(#{args(scope)})"
    when 7 then "[#{args(scope, 3)}]"
    when 8
      k1 = R.pick(SYM_POOL)
      k2 = R.pick(SYM_POOL)
      k2 += "_2" if k1 == k2
      "{ :#{k1} => #{simple(scope)}, :#{k2} => #{simple(scope)} }"
    when 9 then "\"#{R.pick(WORDS)} \#{#{simple(scope)}} #{R.pick(WORDS)}\""
    when 10 then "#{R.pick(@ctx[:consts])}"
    when 11 then "#{recv(scope)}.#{method_name}(#{expr(scope, depth + 1)})"
    when 12 then "#{simple(scope)}.to_s"
    when 13 then "#{recv(scope)}[#{literal}]"
    when 14 then "(#{simple(scope)} || #{literal})"
    else "#{R.pick(@ctx[:consts])}.new(#{args(scope)})"
    end
  end

  def cond(scope)
    v = scope.empty? ? "@#{R.pick(@ctx[:ivars])}" : local(scope)
    case R.rand(10)
    when 0 then "#{v}.nil?"
    when 1 then "#{v}.empty?"
    when 2 then "#{v} == #{literal}"
    when 3 then "@#{R.pick(@ctx[:ivars])} && #{v}"
    when 4 then "respond_to?(:#{R.pick(METHOD_POOL)})"
    when 5 then "#{v}.is_a?(#{R.pick(%w(Hash Array String Symbol Integer Proc))})"
    when 6 then "!#{v}"
    when 7 then "#{v}.#{R.pick(METHOD_POOL)}?"
    when 8 then "defined?(@#{R.pick(@ctx[:ivars])})"
    else "#{v} && #{v}.size > #{R.range(0, 8)}"
    end
  end

  def new_local(scope)
    name = R.pick(LOCAL_POOL)
    scope << name unless scope.include?(name)
    name
  end

  # Returns an array of code lines.
  def stmts(scope, n, depth, ind)
    lines = []
    n.times { lines.concat(stmt(scope, depth, ind)) }
    lines
  end

  # Weighted to match construct frequencies in Rails' own source
  # (~0.4 blocks and ~0.03 rescues per method).
  STMT_WEIGHTS = [
    [:assign, 16], [:ivar, 6], [:memo, 5], [:return_if, 6], [:raise, 3],
    [:call, 18], [:if, 8], [:each, 4.5], [:map, 3], [:case, 2], [:rescue, 0.7],
    [:yield, 2], [:append, 3], [:options, 2], [:call_unless, 3], [:interp, 3],
  ]
  STMT_TABLE = STMT_WEIGHTS.map { |k, w| [k] * (w * 10).to_i }.flatten
  STMT_SIMPLE = STMT_TABLE.reject { |k| [:if, :each, :case, :rescue].include?(k) }

  def stmt(scope, depth, ind)
    pad = "  " * ind
    kind = R.pick(depth > 1 ? STMT_SIMPLE : STMT_TABLE)
    k = { :assign => 0, :ivar => 3, :memo => 4, :return_if => 5, :raise => 6, :call => 7,
          :if => 10, :each => 12, :map => 14, :case => 15, :rescue => 16, :yield => 17,
          :append => 18, :options => 19, :call_unless => 20, :interp => 21 }[kind]
    case k
    when 0, 1, 2
      e = expr(scope)
      ["#{pad}#{new_local(scope)} = #{e}"]
    when 3
      ["#{pad}@#{R.pick(@ctx[:ivars])} = #{expr(scope)}"]
    when 4
      ["#{pad}@#{R.pick(@ctx[:ivars])} ||= #{expr(scope)}"]
    when 5
      ["#{pad}return #{simple(scope)} if #{cond(scope)}"]
    when 6
      ["#{pad}raise #{R.pick(@ctx[:errors])}, \"#{sentence(3, 9)}: \#{#{simple(scope)}.inspect}\" unless #{cond(scope)}"]
    when 7, 8, 9
      ["#{pad}#{recv(scope)}.#{method_name}(#{args(scope)})"]
    when 10, 11
      l = ["#{pad}if #{cond(scope)}"]
      l.concat(stmts(scope, R.skewed(1, 3), depth + 1, ind + 1))
      if R.chance(30)
        l << "#{pad}elsif #{cond(scope)}"
        l.concat(stmts(scope, R.skewed(1, 2), depth + 1, ind + 1))
      end
      if R.chance(50)
        l << "#{pad}else"
        l.concat(stmts(scope, R.skewed(1, 2), depth + 1, ind + 1))
      end
      l << "#{pad}end"
    when 12, 13
      inner = scope.dup
      bp = R.pick(%w(item entry key value name klass record node option part))
      inner << bp
      coll = scope.empty? ? "@#{R.pick(@ctx[:ivars])}" : local(scope)
      l = ["#{pad}#{coll}.#{R.pick(%w(each each each_with_index map select reject))} do |#{bp}|"]
      l.concat(stmts(inner, R.range(1, 4), depth + 1, ind + 1))
      l << "#{pad}end"
    when 14
      coll = scope.empty? ? "@#{R.pick(@ctx[:ivars])}" : local(scope)
      ["#{pad}#{new_local(scope)} = #{coll}.#{R.pick(%w(map select reject detect))} { |x| x.#{R.pick(METHOD_POOL)} }"]
    when 15
      v = scope.empty? ? "@#{R.pick(@ctx[:ivars])}" : local(scope)
      l = ["#{pad}case #{v}"]
      R.range(1, 4).times do
        l << "#{pad}when #{R.chance(50) ? ":#{R.pick(SYM_POOL)}, :#{R.pick(SYM_POOL)}" : R.pick(%w(String Symbol Hash Array Proc Integer))}"
        l.concat(stmts(scope, 1, depth + 1, ind + 1))
      end
      if R.chance(60)
        l << "#{pad}else"
        l << "#{pad}  raise ArgumentError, \"#{sentence(2, 6)} \#{#{v}.inspect}\""
      end
      l << "#{pad}end"
    when 16
      l = ["#{pad}begin"]
      l.concat(stmts(scope, R.skewed(1, 3), depth + 1, ind + 1))
      l << "#{pad}rescue #{R.pick(@ctx[:errors] + %w(NameError ArgumentError NoMethodError))} => e"
      l << "#{pad}  #{R.pick(@ctx[:methods])}(e)"
      if R.chance(30)
        l << "#{pad}ensure"
        l << "#{pad}  @#{R.pick(@ctx[:ivars])} = nil"
      end
      l << "#{pad}end"
    when 17
      ["#{pad}yield(#{simple(scope)}) if block_given?"]
    when 18
      ["#{pad}#{scope.empty? ? "@#{R.pick(@ctx[:ivars])}" : local(scope)} << #{simple(scope)}"]
    when 19
      ["#{pad}options[:#{R.pick(SYM_POOL)}] ||= #{literal}"]
    when 20
      ["#{pad}#{R.pick(@ctx[:methods])}(#{args(scope)}) unless #{cond(scope)}"]
    else
      ["#{pad}#{new_local(scope)} = \"\#{#{simple(scope)}}/\#{#{simple(scope)}}\""]
    end
  end

  def method_def(name, ind, opts = {})
    pad = "  " * ind
    params = []
    np = R.skewed(0, 3)
    np.times { params << R.pick(LOCAL_POOL) }
    params.uniq!
    params << "options = {}" if R.chance(18)
    params << "*args" if R.chance(6)
    params << "&block" if R.chance(8)
    scope = params.map { |p| p.sub(/ = .*/, "").sub(/\A[*&]/, "") }
    scope.delete("options") # used via options[...] only when declared
    has_options = params.include?("options = {}")
    lines = []
    lines << "#{pad}# #{sentence(4, 12).capitalize}." if R.chance(40)
    lines << "#{pad}def #{name}#{params.empty? ? "" : "(#{params.join(", ")})"}"
    size = case R.rand(100)
           when 0..54 then R.range(0, 1)
           when 55..84 then R.range(2, 3)
           when 85..96 then R.range(4, 6)
           else R.range(7, 12)
           end
    body = []
    size.times do
      st = stmt(scope, 0, ind + 1)
      # options[...] lines only make sense when the param exists
      next if !has_options && st.any? { |s| s.include?("options[") }
      body.concat(st)
    end
    body << "#{pad}  super" if opts[:super] && R.chance(30)
    body << "#{pad}  #{expr(scope)}"
    lines.concat(body)
    lines << "#{pad}end"
    lines
  end
end

# ------------------------------------------------------ file emitters
def write(path, content)
  full = File.join(OUT, path)
  FileUtils.mkdir_p(File.dirname(full))
  File.open(full, "w") { |f| f.write(content) }
end

GEM_NAMES = %w(
  core_ext support model record pack view dispatch mailer job cable storage
  text box mail rack rack_session mustermann loofah nokogiri_shim crass
  erubi builder tzdata i18n concurrent zeitwerk thor task_runner marcel mini_mime
  net_imap net_smtp date_ext globalid websocket nio_shim puma_shim bootsnap_shim
  propshaft importmap turbo stimulus jbuilder solid_cache solid_queue
  solid_cable kamal_shim thruster_shim debug_shim web_console
).first(SCALE[:gems])

# Rails gems are big, the long tail is small.
weights = GEM_NAMES.each_with_index.map { |_, i| (10000 / (i + 3)) + 40 }
total_w = weights.inject(0) { |a, b| a + b }
GEM_FILES = weights.map { |w| [(SCALE[:framework_files] * w / total_w), 4].max }

$names = {}         # namespace => { const => true }
def unique_const(ns, base)
  t = ($names[ns] ||= {})
  name = base
  i = 1
  while t[name]
    name = "#{base}#{i}"
    i += 1
  end
  t[name] = true
  name
end

$all_concerns = []   # [const path] available for include by later code
$all_bases = []      # [const path, file] classes usable as superclasses
$stats = Hash.new(0)

def gen_constants(lines, pad)
  consts = []
  R.range(0, 3).times do
    name = R.pick(WORDS).upcase + "_" + R.pick(%w(OPTIONS KEYS DEFAULTS FORMATS PATTERN TYPES NAMES MAP))
    next if consts.include?(name)
    consts << name
    case R.rand(4)
    when 0 then lines << "#{pad}#{name} = [#{(1..R.range(2, 8)).map { ":#{R.pick(SYM_POOL)}" }.join(", ")}].freeze"
    when 1 then lines << "#{pad}#{name} = %w(#{(1..R.range(2, 10)).map { R.pick(WORDS) }.join(" ")}).freeze"
    when 2 then lines << "#{pad}#{name} = /\\A#{R.pick(WORDS)}_(#{R.pick(WORDS)}|#{R.pick(WORDS)})[a-z_]*\\z/"
    else lines << "#{pad}#{name} = { #{(1..R.range(2, 6)).map { R.pick(WORDS) }.uniq.map { |w| "\"#{w}\" => :#{R.pick(SYM_POOL)}" }.join(", ")} }.freeze"
    end
  end
  consts
end

def gen_dsl(lines, pad, kind, ivars, defined)
  if R.chance(55)
    attrs = (1..R.range(1, 5)).map { ivars.empty? ? R.pick(IVAR_POOL) : R.pick(ivars) }.uniq
    lines << "#{pad}#{R.pick(%w(attr_reader attr_reader attr_accessor attr_writer))} #{attrs.map { |a| ":#{a}" }.join(", ")}"
  end
  if kind == :class && R.chance(18)
    lines << "#{pad}class_attribute #{(1..R.range(1, 3)).map { ":#{R.pick(IVAR_POOL)}" }.uniq.join(", ")}#{R.chance(30) ? ", :instance_writer => false" : ""}"
  end
  if kind == :module && R.chance(12)
    lines << "#{pad}mattr_accessor #{(1..R.range(1, 3)).map { ":#{R.pick(IVAR_POOL)}" }.uniq.join(", ")}"
  end
  if R.chance(14)
    lines << "#{pad}delegate #{(1..R.range(1, 4)).map { ":#{R.pick(METHOD_POOL)}" }.uniq.join(", ")}, :to => :#{R.pick(IVAR_POOL)}#{R.chance(25) ? ", :allow_nil => true" : ""}"
  end
  if R.chance(16)
    names = (1..R.range(2, 6)).map { R.pick(WORDS) }.uniq
    lines << "#{pad}%w(#{names.join(" ")}).each do |state|"
    lines << "#{pad}  define_method(\"\#{state}?\") { @#{R.pick(IVAR_POOL)} == state }"
    lines << "#{pad}end"
  end
end

def gen_methods(lines, pad, ctx, count, opts = {})
  bg = BodyGen.new(ctx)
  names = []
  count.times do
    n = R.pick(ctx[:methods])
    next if names.include?(n)
    names << n
    lines << ""
    lines.concat(bg.method_def(n, pad.size / 2, opts))
    $stats[:defs] += 1
  end
  names
end

def gen_module_body(lines, pad, kind, ctx, gem_mod)
  ind = pad.size / 2
  consts = gen_constants(lines, pad)
  ctx[:consts] = ctx[:consts] + consts
  if kind == :concern
    lines << "#{pad}extend Minirails::Concern"
    lines << ""
    lines << "#{pad}included do"
    lines << "#{pad}  class_attribute :#{R.pick(IVAR_POOL)}" if R.chance(50)
    lines << "#{pad}  attr_accessor :#{R.pick(IVAR_POOL)}" if R.chance(40)
    lines << "#{pad}end"
  end
  if (kind == :class || kind == :concern) && !$all_concerns.empty? && R.chance(45)
    R.skewed(1, 2).times { lines << "#{pad}include #{R.pick($all_concerns)}" }
  end
  gen_dsl(lines, pad, kind == :concern ? :module : kind, ctx[:ivars], [])

  nmeth = case R.rand(10)
          when 0..3 then R.range(2, 6)
          when 4..7 then R.range(6, 14)
          else R.range(14, 32)
          end
  defined = gen_methods(lines, pad, ctx, nmeth, :super => kind == :class)
  if R.chance(35)
    lines << ""
    lines << "#{pad}class << self"
    gen_methods(lines, pad + "  ", ctx, R.skewed(1, 6))
    lines << "#{pad}end"
  end
  if kind == :concern
    lines << ""
    lines << "#{pad}module ClassMethods"
    gen_methods(lines, pad + "  ", ctx, R.range(1, 6))
    lines << "#{pad}end"
  end
  if kind == :module && R.chance(40)
    lines << ""
    lines << "#{pad}module_function"
    gen_methods(lines, pad, ctx, R.range(1, 4))
  end
  if R.chance(45)
    lines << ""
    lines << "#{pad}#{R.chance(80) ? "private" : "protected"}"
    defined.concat(gen_methods(lines, pad, ctx, R.range(1, 8)))
  end
  if !defined.empty? && R.chance(15)
    d = R.pick(defined)
    alias_name = R.pick(METHOD_POOL)
    lines << "#{pad}alias_method :#{alias_name}, :#{d}" unless d =~ /[?!]\z/ || alias_name == d
  end
  lines << "#{pad}deprecate :#{R.pick(defined)}" if !defined.empty? && R.chance(3)
end

def gen_framework_file(gem_name, gem_mod, idx, file_index_in_gem, sub)
  lines = []
  lines << "# frozen_string_literal: true" if R.chance(93)
  lines << ""
  R.range(0, 3).times { lines << "# #{sentence(5, 14).capitalize}." }
  lines << ""
  path_mods = [gem_mod]
  path_mods << camel(sub.split("_")) if sub
  ns = path_mods.join("::")
  primary = unique_const(ns, R.pick(CLASSY))
  lines << path_mods.each_with_index.map { |m, i| "#{"  " * i}module #{m}" }.join("\n")
  pad = "  " * path_mods.size
  ind = path_mods.size

  ivars = (1..R.range(2, 10)).map { R.pick(IVAR_POOL) }.uniq
  methods = (1..R.range(8, 40)).map { R.pick(METHOD_POOL) }.uniq
  errors_here = []
  (R.chance(40) ? R.skewed(1, 3) : 0).times do
    en = unique_const(ns, "#{R.pick(CLASSY)}Error")
    errors_here << en
    lines << "#{pad}class #{en} < #{R.chance(70) ? "StandardError" : "ArgumentError"}; end"
    $stats[:modules] += 1
  end
  ctx = {
    :ivars => ivars,
    :methods => methods,
    :consts => $all_bases.empty? ? ["Minirails::OrderedOptions"] : (1..4).map { R.pick($all_bases)[0] },
    :errors => errors_here.empty? ? %w(ArgumentError RuntimeError) : errors_here,
  }

  kind = case R.rand(100)
         when 0..61 then :class
         when 62..85 then :concern
         else :module
         end
  full = "::" + (path_mods + [primary]).join("::")
  requires = []
  case kind
  when :class
    sup = nil
    if !$all_bases.empty? && R.chance(35)
      sup, sfile = R.pick($all_bases)
      requires << sfile
    end
    lines << "#{pad}class #{primary}#{sup ? " < #{sup}" : ""}"
    if R.chance(25)
      lines << "#{pad}  def initialize(#{ivars.first(2).join(", ")})"
      ivars.first(2).each { |iv| lines << "#{pad}    @#{iv} = #{iv}" }
      lines << "#{pad}  end"
    end
  else
    lines << "#{pad}module #{primary}"
  end
  $stats[:modules] += 1
  gen_module_body(lines, pad + "  ", kind, ctx, gem_mod)
  lines << "#{pad}end"

  # Small nested helper classes (Rails has lots of these).
  (R.chance(22) ? R.skewed(1, 2) : 0).times do
    nm = unique_const(ns, R.pick(CLASSY))
    lines << ""
    lines << "#{pad}class #{nm}"
    gen_dsl(lines, pad + "  ", :class, ivars, [])
    gen_methods(lines, pad + "  ", ctx, R.range(1, 5))
    lines << "#{pad}end"
    $stats[:modules] += 1
  end
  path_mods.size.times.to_a.reverse.each { |i| lines << "#{"  " * i}end" }

  rel = "#{gem_name}/#{sub ? sub + "/" : ""}#{Minirails_underscore(primary)}"
  header = requires.uniq.map { |r| "require \"#{r}\"" }
  content = (header.empty? ? "" : header.join("\n") + "\n") + lines.join("\n") + "\n"
  write("gems/#{gem_name}/lib/#{rel}.rb", content)
  case kind
  when :concern then $all_concerns << full
  when :class then $all_bases << [full, rel]
  end
  rel
end

def Minirails_underscore(s)
  s.gsub(/([a-z\d])([A-Z])/, '\1_\2').downcase
end

# Big constant tables, like Rack::Mime::MIME_TYPES, HTTP status codes,
# TZInfo-ish zone maps and HTML entity tables.
def gen_table_file(gem_name, gem_mod, name, n)
  lines = ["# frozen_string_literal: true", "", "module #{gem_mod}", "  #{name} = {"]
  n.times do |i|
    lines << "    \"#{R.pick(WORDS)}#{i}\" => #{R.chance(50) ? "\"#{R.pick(WORDS)}/#{R.pick(WORDS)}-#{i}\"" : "[#{R.range(0, 9999)}, \"#{sentence(1, 3)}\"]"},"
  end
  lines << "  }.freeze"
  lines << "end"
  write("gems/#{gem_name}/lib/#{gem_name}/#{name.downcase}.rb", lines.join("\n") + "\n")
  "#{gem_name}/#{name.downcase}"
end

def gen_railtie(gem_name, gem_mod)
  lines = ["# frozen_string_literal: true", "", "module #{gem_mod}", "  class Railtie < Minirails::Railtie"]
  lines << "    config.#{gem_name} = Minirails::OrderedOptions.new"
  R.range(2, 9).times do
    lines << "    config.#{gem_name}.#{R.pick(IVAR_POOL)} = #{R.pick(["true", "false", "nil", "\"#{R.pick(WORDS)}\"", ":#{R.pick(SYM_POOL)}", R.range(1, 600).to_s, "%w(#{R.pick(WORDS)} #{R.pick(WORDS)})"])}"
  end
  R.range(2, 7).times do |i|
    key = "#{gem_name}.#{R.pick(WORDS)}_#{i}"
    lines << ""
    lines << "    initializer \"#{key}\" do |app|"
    lines << "      app.config.#{gem_name}_#{R.pick(IVAR_POOL)} = Minirails::OrderedOptions.new"
    R.range(1, 4).times do
      lines << "      app.config.#{gem_name}_#{R.pick(IVAR_POOL)} = #{R.chance(40) ? "lambda { |x| x.to_s }" : "{ :#{R.pick(SYM_POOL)} => \"#{R.pick(WORDS)}\", :size_#{R.range(1, 99)} => #{R.range(1, 99)} }"}"
    end
    lines << "    end"
  end
  lines << "  end"
  lines << "end"
  write("gems/#{gem_name}/lib/#{gem_name}/railtie.rb", lines.join("\n") + "\n")
  "#{gem_name}/railtie"
end

FileUtils.rm_rf(OUT)

# ---------------------------------------------------------- framework
gem_mains = []
GEM_NAMES.each_with_index do |gem_name, gi|
  gem_mod = camel(gem_name.split("_"))
  subs = [nil] + (1..R.range(1, 8)).map { R.pick(WORDS) }.uniq
  subs.compact.each { |sb| $names[gem_mod] ||= {}; $names[gem_mod][camel(sb.split("_"))] = true }
  rels = []
  GEM_FILES[gi].times do |fi|
    rels << gen_framework_file(gem_name, gem_mod, gi, fi, R.pick(subs))
  end
  rels << gen_table_file(gem_name, gem_mod, "#{R.pick(WORDS).upcase}_TABLE", R.range(300, 1200)) if gi % 9 == 1
  rels << gen_railtie(gem_name, gem_mod) if gi < 20
  main = ["# frozen_string_literal: true", "", "module #{gem_mod}", "  VERSION = \"#{R.range(1, 8)}.#{R.range(0, 9)}.#{R.range(0, 20)}\"", "end", ""]
  rels.each { |r| main << "require \"#{r}\"" }
  write("gems/#{gem_name}/lib/#{gem_name}.rb", main.join("\n") + "\n")
  gem_mains << gem_name
end

# Middleware classes with a fixed (app, *args) constructor.
mw = ["# frozen_string_literal: true", "", "module RackMiddleware"]
SCALE[:middlewares].times do |i|
  mw << "  class #{CLASSY[i]}Middleware"
  mw << "    def initialize(app, *args)"
  mw << "      @app = app"
  mw << "      @options = args.last.is_a?(Hash) ? args.pop : {}"
  mw << "      @args = args"
  mw << "    end"
  mw << ""
  mw << "    def call(env)"
  mw << "      env[\"#{R.pick(WORDS)}.#{R.pick(WORDS)}\"] ||= @options"
  mw << "      @app.call(env)"
  mw << "    end"
  mw << "  end"
end
mw << "end"
write("gems/rack/lib/rack/middlewares.rb", mw.join("\n") + "\n")

# ------------------------------------------------------------- app
def table_name_for(m)
  Minirails_underscore(m) + "s"
end

models = []
while models.size < SCALE[:models]
  n = camel([R.pick(WORDS), R.pick(WORDS)])
  models << n unless models.include?(n) || Object.const_defined?(n) || GEM_NAMES.map { |g| camel(g.split("_")) }.include?(n)
end

# db/schema.rb
schema = ["Minirails::Schema.define(:version => 2025_11_23_000000) do"]
models.each do |m|
  schema << "  create_table \"#{table_name_for(m)}\", :force => :cascade do |t|"
  R.range(4, 26).times do
    type = R.pick(%w(string string string integer integer boolean datetime text bigint decimal jsonb references))
    col = R.pick(IVAR_POOL)
    opts = []
    opts << ":null => false" if R.chance(35)
    opts << ":default => #{type == "boolean" ? R.pick(%w(true false)) : (type == "string" ? "\"#{R.pick(WORDS)}\"" : R.range(0, 9))}" if R.chance(25)
    opts << ":limit => #{R.pick([255, 64, 8, 2048])}" if type == "string" && R.chance(30)
    schema << "    t.#{type} \"#{col}\"#{opts.empty? ? "" : ", " + opts.join(", ")}"
  end
  schema << "    t.datetime \"created_at\", :null => false"
  schema << "    t.datetime \"updated_at\", :null => false"
  R.range(0, 4).times { schema << "    t.index [\"#{R.pick(IVAR_POOL)}\"], :name => \"index_#{table_name_for(m)}_on_#{R.pick(IVAR_POOL)}\"#{R.chance(30) ? ", :unique => true" : ""}" }
  schema << "  end"
  schema << ""
end
schema << "end"
write("db/schema.rb", schema.join("\n") + "\n")

app_ctx = lambda do
  {
    :ivars => (1..R.range(2, 8)).map { R.pick(IVAR_POOL) }.uniq,
    :methods => (1..R.range(6, 20)).map { R.pick(METHOD_POOL) }.uniq,
    :consts => models.first(10),
    :errors => %w(ArgumentError RuntimeError),
  }
end

write("app/models/application_record.rb", <<-RUBY)
class ApplicationRecord < Minirails::Model::Base
  self.abstract = true
end
RUBY

models.each do |m|
  l = ["class #{m} < ApplicationRecord"]
  others = models - [m]
  R.range(0, 4).times { l << "  belongs_to :#{Minirails_underscore(R.pick(others))}#{R.chance(30) ? ", :optional => true" : ""}" }
  R.range(0, 5).times { l << "  has_many :#{Minirails_underscore(R.pick(others))}s#{R.chance(40) ? ", :dependent => :destroy" : ""}" }
  l << "  has_one :#{Minirails_underscore(R.pick(others))}" if R.chance(30)
  R.range(0, 5).times { l << "  validates :#{R.pick(IVAR_POOL)}, :presence => true#{R.chance(40) ? ", :length => { :maximum => #{R.range(10, 500)} }" : ""}" }
  R.range(0, 4).times { l << "  #{R.pick(%w(before_save after_save before_create after_create after_commit before_destroy))} :#{R.pick(METHOD_POOL).sub(/[?!]\z/, "")}" }
  l << "  after_commit { |record| record.touch_later }" if R.chance(30)
  R.range(0, 4).times { l << "  scope :#{R.pick(SYM_POOL)}, lambda { where(:#{R.pick(IVAR_POOL)} => true).order(:created_at) }" }
  l << "  enum :#{R.pick(IVAR_POOL)}, [#{(1..R.range(2, 6)).map { ":#{R.pick(SAFE_WORDS)}" }.uniq.join(", ")}]" if R.chance(30)
  ctx = app_ctx.call
  gen_methods(l, "  ", ctx, R.range(2, 16))
  if R.chance(50)
    l << ""
    l << "  private"
    gen_methods(l, "  ", ctx, R.range(1, 6))
  end
  l << "end"
  write("app/models/#{Minirails_underscore(m)}.rb", l.join("\n") + "\n")
end

write("app/controllers/application_controller.rb", <<-RUBY)
class ApplicationController < Minirails::Controller::Base
  before_action :authenticate
  before_action :set_locale
  after_action :track_request
  rescue_from ArgumentError, :with => :render_bad_request
  layout "application"

  def authenticate
    @current_user ||= session["user_id"]
  end

  def set_locale
    @locale = params[:locale] || "en"
  end

  def load_context
    @context = { :controller => controller_name, :action => action_name, :locale => @locale }
  end

  def track_request
    (@tracked ||= []) << "\#{controller_name}#\#{action_name}"
  end

  def render_bad_request
    @status = 400
  end
end
RUBY

controllers = models.first(SCALE[:controllers])
controllers.each do |m|
  plural = Minirails_underscore(m) + "s"
  cname = camel(plural.split("_")) + "Controller"
  l = ["class #{cname} < ApplicationController"]
  l << "  before_action :set_#{Minirails_underscore(m)}, :only => [:show, :edit, :update, :destroy]"
  l << "  before_action :#{R.pick(METHOD_POOL) && "load_context"}, :except => [:index]" if R.chance(40)
  %w(index show new edit create update destroy).each do |action|
    l << ""
    l << "  def #{action}"
    case action
    when "index" then l << "    @#{plural} = #{m}.where(:active => true).order(:created_at)"
    when "new" then l << "    @#{Minirails_underscore(m)} = #{m}.new"
    when "create", "update"
      l << "    @#{Minirails_underscore(m)} = #{m}.new(#{Minirails_underscore(m)}_params)"
      l << "    if @#{Minirails_underscore(m)}.save"
      l << "      redirect_to(@#{Minirails_underscore(m)}, :notice => \"#{m} was successfully #{action}d.\")"
      l << "    else"
      l << "      render(:#{action == "create" ? "new" : "edit"}, :status => :unprocessable_entity)"
      l << "    end"
    when "destroy"
      l << "    @#{Minirails_underscore(m)}.destroy!"
      l << "    redirect_to(#{plural}_path, :notice => \"#{m} was successfully destroyed.\", :status => :see_other)"
    else l << "    respond_to(:html, :json)"
    end
    l << "  end"
  end
  ctx = app_ctx.call
  ctx[:methods] -= ["set_#{Minirails_underscore(m)}", "#{Minirails_underscore(m)}_params"]
  gen_methods(l, "  ", ctx, R.range(0, 6))
  l << ""
  l << "  private"
  l << ""
  l << "  def set_#{Minirails_underscore(m)}"
  l << "    @#{Minirails_underscore(m)} = #{m}.find(params[:id])"
  l << "  end"
  l << ""
  l << "  def #{Minirails_underscore(m)}_params"
  l << "    params.require(:#{Minirails_underscore(m)}).permit(#{(1..R.range(2, 10)).map { ":#{R.pick(IVAR_POOL)}" }.uniq.join(", ")})"
  l << "  end"
  l << "end"
  write("app/controllers/#{Minirails_underscore(cname)}.rb", l.join("\n") + "\n")
end

{ "helpers" => [SCALE[:helpers], "Helper", :module],
  "jobs" => [SCALE[:jobs], "Job", :class],
  "mailers" => [SCALE[:mailers], "Mailer", :class],
  "services" => [SCALE[:services], "Service", :class] }.each do |dir, (count, suffix, kind)|
  names = []
  while names.size < count
    n = camel([R.pick(WORDS), R.pick(WORDS)]) + suffix
    names << n unless names.include?(n)
  end
  names.each do |n|
    l = [kind == :module ? "module #{n}" : "class #{n}"]
    ctx = app_ctx.call
    gen_dsl(l, "  ", kind, ctx[:ivars], [])
    gen_methods(l, "  ", ctx, R.range(2, 12))
    l << "end"
    write("app/#{dir}/#{Minirails_underscore(n)}.rb", l.join("\n") + "\n")
  end
end

# config/routes.rb
routes = ["Minirails.application.routes.draw do", "  root \"#{Minirails_underscore(controllers.first)}s#index\""]
controllers.each_with_index do |m, i|
  plural = Minirails_underscore(m) + "s"
  if i % 9 == 4
    routes << "  namespace :admin do"
    routes << "    resources :#{plural}, :only => [:index, :show, :update]"
    routes << "  end"
  end
  if i % 5 == 2 && i + 1 < controllers.size
    routes << "  resources :#{plural} do"
    routes << "    resources :#{Minirails_underscore(controllers[i + 1])}s, :only => [:index, :create]"
    routes << "  end"
  else
    routes << "  resources :#{plural}#{R.chance(50) ? ", :only => [:index, :show]" : ""}"
  end
  routes << "  get \"/#{plural}/:id/#{R.pick(WORDS)}\", :to => \"#{plural}##{R.pick(WORDS)}\", :as => \"#{R.pick(WORDS)}_#{Minirails_underscore(m)}\"" if R.chance(40)
end
routes << "  get \"/up\", :to => \"rails/health#show\", :as => \"rails_health_check\""
routes << "end"
write("config/routes.rb", routes.join("\n") + "\n")

# config/locales/*.rb (Ruby-format locale files, supported by Rails' I18n)
def locale_tree(depth, budget)
  h = {}
  while budget[0] > 0
    k = R.pick(WORDS)
    if depth < 3 && R.chance(30)
      h[k] = locale_tree(depth + 1, budget)
    else
      h[k] = sentence(1, 10).capitalize
      budget[0] -= 1
    end
    break if R.chance(depth * 5 + 4)
  end
  h
end

def dump_tree(h, ind)
  pad = "  " * ind
  out = ["{"]
  h.each { |k, v| out << "#{pad}  :#{k} => #{v.is_a?(Hash) ? dump_tree(v, ind + 1) : v.inspect}," }
  out << "#{pad}}"
  out.join("\n")
end

%w(en en_gb fr).each_with_index do |loc, li|
  budget = [SCALE[:locale_leaves] / (li == 0 ? 2 : 4)]
  tree = {}
  while budget[0] > 0
    tree[R.pick(WORDS)] = locale_tree(1, budget)
  end
  write("config/locales/#{loc}.rb", "{ :#{loc} => #{dump_tree(tree, 0)} }\n")
end

# ------------------------------------------------------ locale YAML
# What a real app's I18n load path holds: the framework gems' en.yml
# (activesupport/activemodel/activerecord/actionview), a rails-i18n-style
# gem with the other locales, and the app's config/locales/**/*.yml (models,
# views, mailers...). Uses its own RNG so the Ruby code above is unchanged.
Y = LCG.new(20260214)

YAML_RESERVED = /\A(y|Y|n|N|yes|Yes|YES|no|No|NO|true|True|TRUE|false|False|FALSE|on|On|ON|off|Off|OFF|null|Null|NULL|~)\z/

def ywords(min, max)
  (1..Y.range(min, max)).map { Y.pick(WORDS) }.join(" ")
end

def ykey(k)
  k = k.to_s
  k =~ /\A[a-z_][a-z0-9_]*\z/ && k !~ YAML_RESERVED ? k : "\"#{k}\""
end

def ydq(s)
  "\"" + s.gsub(/["\\]/) { |c| "\\" + c } + "\""
end

def yscalar(v)
  case v
  when nil then Y.chance(50) ? "~" : "null"
  when true, false, Integer, Float then v.to_s
  when Symbol then ":#{v}"
  else
    needs = v.empty? || v =~ YAML_RESERVED || v =~ /\A[-+.]?\d/ || v =~ /\A[-?:,\[\]{}#&*!|>'"%@`~ ]/ ||
            v =~ /(: | #|:\z|\s\z)/
    if needs || Y.chance(25)
      !v.include?("'") && !v.include?("\\") && Y.chance(30) ? "'#{v}'" : ydq(v)
    else
      v
    end
  end
end

def simple_item?(x)
  x.nil? || x.is_a?(Integer) || (x.is_a?(String) && x =~ /\A[A-Za-z][A-Za-z ]*\z/)
end

def yemit(out, h, ind)
  pad = "  " * ind
  h.each do |k, v|
    out << "#{pad}# #{ywords(2, 8)}" if Y.chance(3)
    key = ykey(k)
    if v.is_a?(Hash)
      if v.empty?
        out << "#{pad}#{key}: {}"
      else
        out << "#{pad}#{key}:"
        yemit(out, v, ind + 1)
      end
    elsif v.is_a?(Array)
      if v.all? { |x| simple_item?(x) } && Y.chance(35)
        out << "#{pad}#{key}: [#{v.map { |x| x.nil? ? "~" : yscalar(x) }.join(", ")}]"
      else
        out << "#{pad}#{key}:"
        ipad = Y.chance(50) ? pad : pad + "  "  # Rails' own files don't indent "- "
        v.each { |x| out << "#{ipad}- #{yscalar(x)}" }
      end
    elsif v.is_a?(String) && v.include?("\n")
      out << "#{pad}#{key}: |#{v.end_with?("\n") ? "" : "-"}"
      v.chomp.split("\n", -1).each { |l| out << (l.empty? ? "" : "#{pad}  #{l}") }
    else
      s = yscalar(v)
      out << "#{pad}#{key}: #{s}#{s =~ /\A["']/ || !Y.chance(3) ? "" : " # #{ywords(1, 4)}"}"
    end
  end
end

def write_yaml(path, tree)
  out = ["# #{ywords(3, 9)}"]
  out << "---" if Y.chance(20)
  yemit(out, tree, 0)
  write(path, out.join("\n") + "\n")
end

# Deterministic pseudo-translation: keeps %{interpolations} and strftime
# directives, swaps words, sprinkles in non-ASCII (UTF-8) characters.
FR_ACCENTS = %w(é è à ç ê ô û ï)
def pseudo_translate(s, salt)
  s.gsub(/%\{\w+\}|%[-^]?[a-zA-Z]|[A-Za-z]+/) do |w|
    next w if w[0, 1] == "%"
    h = 0
    (w.downcase + salt).each_byte { |b| h = (h * 31 + b) & 0xffffff }
    t = WORDS[h % WORDS.size].dup
    t << FR_ACCENTS[h % FR_ACCENTS.size] if h % 3 == 0
    w =~ /\A[A-Z]/ ? t.capitalize : t
  end
end

def translate_tree(v, salt)
  case v
  when Hash
    h = {}
    v.each { |k, x| h[k] = translate_tree(x, salt) }
    h
  when Array then v.map { |x| translate_tree(x, salt) }
  when String then pseudo_translate(v, salt)
  else v
  end
end

def plural_forms(one, other)
  { "one" => one, "other" => other }
end

FW_LOCALES = {}
FW_LOCALES["support"] = {
  "date" => {
    "abbr_day_names" => %w(Sun Mon Tue Wed Thu Fri Sat),
    "abbr_month_names" => [nil] + %w(Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec),
    "day_names" => %w(Sunday Monday Tuesday Wednesday Thursday Friday Saturday),
    "formats" => { "default" => "%Y-%m-%d", "long" => "%B %-d, %Y", "short" => "%b %-d" },
    "month_names" => [nil] + %w(January February March April May June July August September October November December),
    "order" => [:year, :month, :day],
  },
  "number" => {
    "currency" => { "format" => { "delimiter" => ",", "format" => "%u%n", "negative_format" => "-%u%n", "precision" => 2,
                                  "separator" => ".", "significant" => false, "strip_insignificant_zeros" => false, "unit" => "$" } },
    "format" => { "delimiter" => ",", "precision" => 3, "round_mode" => "default", "separator" => ".",
                  "significant" => false, "strip_insignificant_zeros" => false },
    "human" => {
      "decimal_units" => { "format" => "%n %u", "units" => { "billion" => "Billion", "million" => "Million",
                           "quadrillion" => "Quadrillion", "thousand" => "Thousand", "trillion" => "Trillion", "unit" => "" } },
      "format" => { "delimiter" => "", "precision" => 3, "significant" => true, "strip_insignificant_zeros" => true },
      "storage_units" => { "format" => "%n %u", "units" => { "byte" => plural_forms("Byte", "Bytes"), "eb" => "EB",
                           "gb" => "GB", "kb" => "KB", "mb" => "MB", "pb" => "PB", "tb" => "TB", "zb" => "ZB" } },
    },
    "percentage" => { "format" => { "delimiter" => "", "format" => "%n%" } },
    "precision" => { "format" => { "delimiter" => "" } },
  },
  "support" => { "array" => { "last_word_connector" => ", and ", "two_words_connector" => " and ", "words_connector" => ", " } },
  "time" => { "am" => "am", "formats" => { "default" => "%a, %d %b %Y %H:%M:%S %z", "long" => "%B %d, %Y %H:%M",
              "short" => "%d %b %H:%M" }, "pm" => "pm" },
}
FW_LOCALES["model"] = {
  "errors" => {
    "format" => "%{attribute} %{message}",
    "messages" => {
      "accepted" => "must be accepted", "blank" => "can't be blank", "confirmation" => "doesn't match %{attribute}",
      "empty" => "can't be empty", "equal_to" => "must be equal to %{count}", "even" => "must be even",
      "exclusion" => "is reserved", "greater_than" => "must be greater than %{count}",
      "greater_than_or_equal_to" => "must be greater than or equal to %{count}", "in" => "must be in %{count}",
      "inclusion" => "is not included in the list", "invalid" => "is invalid", "less_than" => "must be less than %{count}",
      "less_than_or_equal_to" => "must be less than or equal to %{count}", "model_invalid" => "Validation failed: %{errors}",
      "not_a_number" => "is not a number", "not_an_integer" => "must be an integer", "odd" => "must be odd",
      "other_than" => "must be other than %{count}", "present" => "must be blank",
      "password_too_long" => "is too long", "required" => "must exist", "taken" => "has already been taken",
      "too_long" => plural_forms("is too long (maximum is 1 character)", "is too long (maximum is %{count} characters)"),
      "too_short" => plural_forms("is too short (minimum is 1 character)", "is too short (minimum is %{count} characters)"),
      "wrong_length" => plural_forms("is the wrong length (should be 1 character)", "is the wrong length (should be %{count} characters)"),
    },
  },
}
FW_LOCALES["record"] = {
  "activerecord" => { "errors" => { "messages" => {
    "record_invalid" => "Validation failed: %{errors}",
    "restrict_dependent_destroy" => { "has_many" => "Cannot delete record because dependent %{record} exist",
                                      "has_one" => "Cannot delete record because a dependent %{record} exists" },
  } } },
}
dist = {}
%w(about_x_hours about_x_months about_x_years almost_x_years less_than_x_minutes less_than_x_seconds over_x_years
   x_days x_minutes x_months x_seconds x_years).each do |k|
  unit = k[/x_(\w+)\z/, 1].sub(/s\z/, "")
  pre = k.sub(/_?x_\w+\z/, "").tr("_", " ")
  dist[k] = plural_forms("#{pre} 1 #{unit}".strip, "#{pre} %{count} #{unit}s".strip)
end
dist["half_a_minute"] = "half a minute"
FW_LOCALES["view"] = {
  "datetime" => { "distance_in_words" => dist,
                  "prompts" => { "day" => "Day", "hour" => "Hour", "minute" => "Minute", "month" => "Month", "second" => "Second", "year" => "Year" } },
  "helpers" => { "select" => { "prompt" => "Please select" },
                 "submit" => { "create" => "Create %{model}", "submit" => "Save %{model}", "update" => "Update %{model}" } },
}

FW_LOCALES.each do |gem_name, tree|
  next unless GEM_NAMES.include?(gem_name)
  write_yaml("gems/#{gem_name}/lib/#{gem_name}/locale/en.yml", { "en" => tree })
end
# rails-i18n stand-in: every framework key in the app's other locales.
if GEM_NAMES.include?("i18n")
  all_fw = {}
  FW_LOCALES.each_value { |t| all_fw.update(t) }
  %w(en_gb fr).each { |loc| write_yaml("gems/i18n/lib/i18n/locale/#{loc}.yml", { loc => translate_tree(all_fw, loc) }) }
end

# App: one file per model and per controller and locale, like
# config/locales/models/user.fr.yml; plus top-level en.yml / fr.yml.
model_cols = {}
cur = nil
schema.each do |l|
  if l =~ /create_table "(\w+)"/
    cur = (model_cols[$1] = [])
  elsif cur && l =~ /t\.\w+ "(\w+)"/
    cur << $1 unless cur.include?($1)
  end
end

def humanize(s)
  s.tr("_", " ").sub(/\A\w/) { |c| c.upcase }
end

%w(en fr).each do |loc|
  tr = lambda { |t| loc == "en" ? t : translate_tree(t, loc) }
  models.each do |m|
    table = table_name_for(m)
    um = Minirails_underscore(m)
    attrs = {}
    model_cols[table].each { |c| attrs[c] = humanize(c) }
    tree = { "activerecord" => {
      "models" => { um => plural_forms(humanize(um), humanize(table)) },
      "attributes" => { um => attrs },
    } }
    errs = {}
    model_cols[table].each do |c|
      next unless Y.chance(25)
      errs[c] = {}
      Y.range(1, 3).times { errs[c][Y.pick(%w(blank invalid taken too_long too_short inclusion))] = ywords(2, 7) }
    end
    tree["activerecord"]["errors"] = { "models" => { um => { "attributes" => errs } } } unless errs.empty?
    write_yaml("config/locales/models/#{um}.#{loc}.yml", { loc => tr.call(tree) })
  end

  controllers.each do |m|
    plural = table_name_for(m)
    um = Minirails_underscore(m)
    views = {
      "index" => { "title" => humanize(plural), "new" => "New #{humanize(um).downcase}",
                   "empty" => "No #{humanize(plural).downcase} yet.", "search_placeholder" => "Search #{humanize(plural).downcase}..." },
      "show" => { "title" => "%{name}", "edit" => "Edit", "back" => "Back to #{humanize(plural).downcase}",
                  "destroy_confirm" => "Are you sure?" },
      "form" => { "submit" => "Save", "cancel" => "Cancel" },
      "flash" => { "created" => "#{humanize(um)} was successfully created.", "updated" => "#{humanize(um)} was successfully updated.",
                   "destroyed" => "#{humanize(um)} was successfully destroyed." },
    }
    Y.range(0, 4).times do
      views[Y.pick(WORDS)] = { "title" => ywords(1, 4).capitalize, "description" => ywords(4, 14).capitalize + "." }
    end
    write_yaml("config/locales/views/#{plural}.#{loc}.yml", { loc => { plural => tr.call(views) } })
  end
end

def app_yaml_tree(depth, budget)
  h = {}
  while budget[0] > 0
    k = Y.pick(WORDS)
    r = Y.rand(100)
    if depth < 4 && r < 22
      h[k] = app_yaml_tree(depth + 1, budget)
      next
    end
    h[k] =
      if r < 26 then (1..Y.range(2, 6)).map { ywords(1, 3).capitalize }
      elsif r < 30 then (1..Y.range(2, 7)).map { "#{ywords(3, 12).capitalize}." }.join("\n") + "\n"
      elsif r < 33 then Y.chance(50)
      elsif r < 36 then Y.range(1, 500)
      elsif r < 50 then plural_forms("1 #{Y.pick(WORDS)}", "%{count} #{Y.pick(WORDS)}s")
      elsif r < 62 then "#{ywords(1, 6).capitalize} %{#{Y.pick(WORDS)}}"
      else ywords(1, 9).capitalize
      end
    budget[0] -= 1
    break if Y.chance(depth * 6 + 3)
  end
  h
end

base = {}
budget = [900]
base[Y.pick(WORDS)] = app_yaml_tree(1, budget) while budget[0] > 0
write_yaml("config/locales/en.yml", { "en" => base })
write_yaml("config/locales/fr.yml", { "fr" => translate_tree(base, "fr") })

# config/initializers
inits = []
inits << ["inflections", lambda { |l|
  l << "Minirails::Inflector.inflections do |inflect|"
  l << "  inflect.plural(/$/, \"s\")"
  l << "  inflect.plural(/s$/i, \"s\")"
  l << "  inflect.plural(/(ax|test)is$/i, '\\1es')"
  l << "  inflect.plural(/(octop|vir)us$/i, '\\1i')"
  l << "  inflect.plural(/([^aeiouy]|qu)y$/i, '\\1ies')"
  l << "  inflect.plural(/(x|ch|ss|sh)$/i, '\\1es')"
  l << "  inflect.singular(/s$/i, \"\")"
  l << "  inflect.singular(/([^aeiouy]|qu)ies$/i, '\\1y')"
  l << "  inflect.singular(/(x|ch|ss|sh)es$/i, '\\1')"
  60.times { l << "  inflect.#{R.pick(%w(plural singular))}(/(#{R.pick(WORDS)})#{R.pick(%w(us is ex ix ox um on))}$/i, '\\1#{R.pick(%w(i es ices a ices en))}')" }
  25.times { l << "  inflect.irregular(\"#{R.pick(WORDS)}\", \"#{R.pick(WORDS)}en\")" }
  l << "  inflect.uncountable(%w(#{(1..30).map { R.pick(WORDS) }.uniq.join(" ")}))"
  10.times { l << "  inflect.acronym(\"#{R.pick(WORDS).upcase[0, 4]}\")" }
  l << "end"
}]
inits << ["mime_types", lambda { |l|
  80.times { |i| l << "Minirails::Mime::Type.register(\"#{R.pick(%w(application text image audio video))}/#{R.pick(WORDS)}-#{i}\", :#{R.pick(WORDS)}#{i}, [\"#{R.pick(WORDS)}/x-#{i}\"], [\"#{R.pick(WORDS)[0, 3]}#{i}\"])" }
}]
inits << ["filter_parameter_logging", lambda { |l|
  l << "Minirails.application.config.filter_parameters = [#{(1..12).map { ":#{R.pick(WORDS)}" }.join(", ")}, /\\Apassword/i, /token\\z/]"
}]
14.times do |i|
  inits << ["#{R.pick(WORDS)}_#{i}", lambda { |l|
    l << "Minirails.application.config.#{R.pick(WORDS)}_#{i} = Minirails::OrderedOptions.new"
    R.range(4, 20).times { l << "Minirails.application.config.#{R.pick(WORDS)}_#{i}_#{R.pick(IVAR_POOL)} = #{R.pick(["true", "\"#{sentence(1, 3)}\"", ":#{R.pick(SYM_POOL)}", R.range(1, 9000).to_s, "{ :#{R.pick(SYM_POOL)} => #{R.range(1, 9)} }", "lambda { |req| req.to_s }"])}" }
  }]
end
inits.each do |(name, gen)|
  l = []
  gen.call(l)
  write("config/initializers/#{name}.rb", l.join("\n") + "\n")
end

# config/application.rb
app = []
app << "Minirails.application = Minirails::Application.new(APP_ROOT)"
app << "config = Minirails.application.config"
app << "config.load_defaults = \"8.1\""
app << "config.eager_load = true"
app << "config.time_zone = \"UTC\""
120.times { app << "config.#{R.pick(IVAR_POOL)} = #{R.pick(["true", "false", "\"#{sentence(1, 3)}\"", ":#{R.pick(SYM_POOL)}", R.range(1, 9000).to_s, "%w(#{R.pick(WORDS)} #{R.pick(WORDS)})"])}" }
SCALE[:middlewares].times { |i| app << "Minirails.application.middleware.use(RackMiddleware::#{CLASSY[i]}Middleware#{R.chance(50) ? ", { :#{R.pick(SYM_POOL)} => \"#{R.pick(WORDS)}\" }" : ""})" }
write("config/application.rb", app.join("\n") + "\n")

write("config/gems.rb", gem_mains.map { |g| "require \"#{g}\"" }.join("\n") + "\n")
write("MANIFEST", "gems=#{gem_mains.join(",")}\n")

puts "generated #{Dir[File.join(OUT, "**", "*.rb")].size} files, #{$stats[:modules]} framework modules, #{$stats[:defs]} defs"
puts "lines: #{Dir[File.join(OUT, "**", "*.rb")].inject(0) { |a, f| a + File.read(f).count("\n") }}"
