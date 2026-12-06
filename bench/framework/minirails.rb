# frozen_string_literal: true
#
# Minirails: a tiny, dependency-free re-implementation of the Rails idioms that
# shape a booted Rails process's heap: concerns, class_attribute, delegate
# (string module_eval), mattr_accessor, callback chains, validations,
# associations, attribute methods generated from a schema, a route set with
# compiled regexps, an I18n store, inflection rules, MIME registry, middleware
# stack and an initializer graph.
#
# Deliberately written in the common subset of Ruby 1.8.7 .. ruby-head:
# no `->`, no `key:` hashes, no keyword args, no `singleton_class`, no
# `each_with_object`, no `public_send`, no `require_relative`.

module Minirails
  VERSION = "1.0.0"

  def self.singleton_class_of(obj)
    class << obj; self; end
  end

  # ---------------------------------------------------------------- Concern
  module Concern
    def self.extended(base)
      base.instance_variable_set(:@_dependencies, [])
    end

    def append_features(base)
      if base.instance_variable_defined?(:@_dependencies)
        base.instance_variable_get(:@_dependencies) << self
        false
      else
        return false if base < self
        @_dependencies.each { |dep| base.send(:include, dep) }
        super
        base.extend const_get(:ClassMethods) if const_defined?(:ClassMethods)
        base.class_eval(&@_included_block) if instance_variable_defined?(:@_included_block)
        true
      end
    end

    def included(base = nil, &block)
      if base.nil?
        @_included_block = block
      else
        super
      end
    end

    def class_methods(&block)
      mod = const_defined?(:ClassMethods) ? const_get(:ClassMethods) : const_set(:ClassMethods, Module.new)
      mod.module_eval(&block)
    end
  end

  # ------------------------------------------------------ core extensions
  module ModuleExt
    def mattr_reader(*syms)
      syms.each do |sym|
        module_eval("def self.#{sym}; @@#{sym} = nil unless defined?(@@#{sym}); @@#{sym}; end\n" \
                    "def #{sym}; @@#{sym} = nil unless defined?(@@#{sym}); @@#{sym}; end", __FILE__, __LINE__)
      end
    end

    def mattr_writer(*syms)
      syms.each do |sym|
        module_eval("def self.#{sym}=(obj); @@#{sym} = obj; end\n" \
                    "def #{sym}=(obj); @@#{sym} = obj; end", __FILE__, __LINE__)
      end
    end

    def mattr_accessor(*syms)
      mattr_reader(*syms)
      mattr_writer(*syms)
    end

    # Rails' delegate generates real methods with module_eval(string).
    def delegate(*methods)
      options = methods.pop
      to = options[:to]
      prefix = options[:prefix] ? "#{options[:prefix] == true ? to : options[:prefix]}_" : ""
      allow_nil = options[:allow_nil]
      methods.each do |method|
        name = "#{prefix}#{method}"
        body = if allow_nil
          "_ = #{to}\n  _.#{method}(*args, &block) if !_.nil? || nil.respond_to?(:#{method})"
        else
          "_ = #{to}\n  _.#{method}(*args, &block)"
        end
        module_eval("def #{name}(*args, &block)\n  #{body}\nend", __FILE__, __LINE__)
      end
    end

    def attr_internal_accessor(*attrs)
      attrs.each do |attr|
        module_eval("def #{attr}; @_#{attr}; end\ndef #{attr}=(v); @_#{attr} = v; end", __FILE__, __LINE__)
      end
    end

    def alias_attribute(new_name, old_name)
      module_eval("def #{new_name}; #{old_name}; end\n" \
                  "def #{new_name}?; !!#{old_name}; end\n" \
                  "def #{new_name}=(v); self.#{old_name} = v; end", __FILE__, __LINE__)
    end

    def deprecate(*names)
      names.each do |name|
        next unless method_defined?(name)
        orig = "_deprecated_#{name}"
        alias_method orig, name
        define_method(name) do |*args|
          Minirails.deprecator.warn("#{name} is deprecated")
          send(orig, *args)
        end
      end
    end
  end
  Module.send(:include, ModuleExt)

  module ClassExt
    # class_attribute, shaped like Rails 8.1: two closures per attribute
    # (see ClassAttribute.redefine) plus string-eval'd readers/predicates.
    def class_attribute(*attrs)
      options = attrs.last.is_a?(Hash) ? attrs.pop : {}
      instance_reader = options.fetch(:instance_reader, true)
      instance_writer = options.fetch(:instance_writer, true)
      default = options[:default]
      code = []
      attrs.each do |name|
        ns = "__class_attr_#{name}"
        ClassAttribute.redefine(self, name, ns, default)
        code << "class << self; def #{name}; #{ns}; end; def #{name}=(value); self.#{ns} = value; end; def #{name}?; !!self.#{name}; end; end"
        code << "def #{name}; defined?(@#{name}) ? @#{name} : self.class.#{name}; end" if instance_reader
        code << "def #{name}?; !!self.#{name}; end" if instance_reader
        code << "attr_writer :#{name}" if instance_writer
      end
      class_eval(code.join("\n"), __FILE__, __LINE__)
    end

    def cattr_accessor(*syms)
      mattr_accessor(*syms)
    end
  end
  Class.send(:include, ClassExt)

  module ClassAttribute
    def self.redefine(owner, name, ns, value)
      meta = Minirails.singleton_class_of(owner)
      meta.send(:define_method, ns) { value }
      meta.send(:private, ns)
      meta.send(:define_method, "#{ns}=") do |new_value|
        if owner.equal?(self)
          value = new_value
        else
          ClassAttribute.redefine(self, name, ns, new_value)
        end
      end
      meta.send(:private, "#{ns}=")
    end
  end

  class Deprecation
    attr_reader :gem_name, :horizon, :messages
    def initialize(horizon, gem_name)
      @horizon = horizon
      @gem_name = gem_name
      @messages = []
    end

    def warn(message)
      @messages << message
    end
  end

  def self.deprecator
    @deprecator ||= Deprecation.new("2.0", "Minirails")
  end

  # ------------------------------------------------------- OrderedOptions
  class OrderedOptions < Hash
    def []=(key, value)
      super(key.to_sym, value)
    end

    def [](key)
      super(key.to_sym)
    end

    def method_missing(name, *args)
      name_string = name.to_s
      if name_string[-1, 1] == "="
        self[name_string[0..-2]] = args.first
      elsif name_string[-1, 1] == "!"
        self[name_string[0..-2]] || raise(ArgumentError, ":#{name_string[0..-2]} is blank")
      else
        self[name]
      end
    end
  end

  # ------------------------------------------------------------ Callbacks
  module Callbacks
    class Callback
      attr_reader :kind, :name, :filter, :options, :if_conditions, :unless_conditions
      def initialize(name, kind, filter, options)
        @name = name
        @kind = kind
        @filter = filter
        @options = options
        @if_conditions = Array(options[:if])
        @unless_conditions = Array(options[:unless])
        @key = filter.is_a?(Symbol) ? filter : filter.object_id
      end

      def matches?(kind, filter)
        @kind == kind && @filter == filter
      end
    end

    class CallbackChain
      include Enumerable
      attr_reader :name, :config
      def initialize(name, config)
        @name = name
        @config = config
        @chain = []
      end

      def each(&block)
        @chain.each(&block)
      end

      def append(cb)
        @chain.delete_if { |c| c.matches?(cb.kind, cb.filter) }
        @chain.push(cb)
      end

      def initialize_copy(other)
        super
        @chain = other.instance_variable_get(:@chain).dup
      end

      def size
        @chain.size
      end
    end

    def self.included(base)
      base.extend ClassMethods
      base.class_attribute :__callbacks, :instance_writer => false
      base.__callbacks = {}
    end

    module ClassMethods
      def define_callbacks(*names)
        options = names.last.is_a?(Hash) ? names.pop : {}
        names.each do |name|
          cbs = __callbacks.dup
          cbs[name.to_sym] = CallbackChain.new(name, options)
          self.__callbacks = cbs
          module_eval("def _run_#{name}_callbacks(&block); run_callbacks(:#{name}, &block); end", __FILE__, __LINE__)
        end
      end

      def set_callback(name, *filter_list, &block)
        options = filter_list.last.is_a?(Hash) ? filter_list.pop : {}
        kind = [:before, :after, :around].include?(filter_list.first) ? filter_list.shift : :before
        filter_list.unshift(block) if block
        cbs = {}
        __callbacks.each { |k, v| cbs[k] = v }
        chain = (cbs[name.to_sym] || CallbackChain.new(name, {})).dup
        filter_list.each { |f| chain.append(Callback.new(name, kind, f, options)) }
        cbs[name.to_sym] = chain
        self.__callbacks = cbs
      end
    end

    def run_callbacks(kind)
      __callbacks[kind].each do |cb|
        f = cb.filter
        f.is_a?(Symbol) ? send(f) : instance_exec(&f)
      end
      yield if block_given?
    end
  end

  # ---------------------------------------------------------- Inflector
  module Inflector
    class Inflections
      attr_reader :plurals, :singulars, :uncountables, :humans, :acronyms, :irregulars
      def self.instance
        @instance ||= new
      end

      def initialize
        @plurals = []
        @singulars = []
        @uncountables = []
        @humans = []
        @acronyms = {}
        @irregulars = {}
      end

      def plural(rule, replacement)
        @plurals.unshift([rule.is_a?(String) ? Regexp.new(Regexp.escape(rule)) : rule, replacement])
      end

      def singular(rule, replacement)
        @singulars.unshift([rule.is_a?(String) ? Regexp.new(Regexp.escape(rule)) : rule, replacement])
      end

      def irregular(singular, plural)
        @irregulars[singular] = plural
        plural(Regexp.new("(#{singular[0, 1]})#{singular[1..-1]}$", Regexp::IGNORECASE), '\1' + plural[1..-1])
        singular(Regexp.new("(#{plural[0, 1]})#{plural[1..-1]}$", Regexp::IGNORECASE), '\1' + singular[1..-1])
      end

      def uncountable(*words)
        @uncountables.concat(words.flatten.map { |w| w.downcase })
      end

      def acronym(word)
        @acronyms[word.downcase] = word
      end

      def human(rule, replacement)
        @humans.unshift([rule, replacement])
      end
    end

    def self.inflections
      yield Inflections.instance if block_given?
      Inflections.instance
    end

    def self.apply(word, rules)
      result = word.to_s.dup
      return result if result.empty? || Inflections.instance.uncountables.include?(result.downcase)
      rules.each { |(rule, replacement)| break if result.sub!(rule, replacement) }
      result
    end

    def self.pluralize(word)
      apply(word, Inflections.instance.plurals)
    end

    def self.singularize(word)
      apply(word, Inflections.instance.singulars)
    end

    def self.underscore(camel)
      word = camel.to_s.gsub("::", "/")
      word = word.gsub(/([A-Z\d]+)([A-Z][a-z])/, '\1_\2')
      word = word.gsub(/([a-z\d])([A-Z])/, '\1_\2')
      word.tr("-", "_").downcase
    end

    def self.camelize(term)
      term.to_s.split("/").map { |seg| seg.split("_").map { |w| w.capitalize }.join }.join("::")
    end

    def self.tableize(class_name)
      pluralize(underscore(class_name))
    end
  end

  # --------------------------------------------------------------- Mime
  module Mime
    class Type
      attr_reader :symbol, :string, :synonyms, :hash
      @register = {}
      @extensions = {}
      class << self
        attr_reader :register_table, :extension_table
      end

      def self.register(string, symbol, synonyms = [], extensions = [])
        @register_table ||= {}
        @extension_table ||= {}
        t = new(string, symbol, synonyms)
        @register_table[symbol] = t
        ([symbol.to_s] + extensions).each { |ext| @extension_table[ext] = t }
        t
      end

      def initialize(string, symbol, synonyms)
        @string = string
        @symbol = symbol
        @synonyms = synonyms
        @hash = [string, symbol].hash
      end

      def to_s
        @string
      end
    end
  end

  # ----------------------------------------------------------- Routing
  module Routing
    class Node
      attr_reader :type, :left, :right
      def initialize(type, left, right = nil)
        @type = type
        @left = left
        @right = right
      end
    end

    class Route
      attr_reader :name, :verb, :path, :defaults, :requirements, :segment_keys, :ast, :path_regexp, :app
      def initialize(name, verb, path, defaults, requirements)
        @name = name
        @verb = verb
        @path = path
        @defaults = defaults
        @requirements = requirements
        @segment_keys = path.scan(/:(\w+)/).map { |m| m.first.to_sym }
        @ast = Route.parse(path)
        source = Regexp.escape(path.sub("(.:format)", "")).gsub(/:(\w+)/) do
          req = requirements[$1.to_sym]
          req ? "(#{req.source})" : "([^/.?]+)"
        end
        @path_regexp = Regexp.new("\\A#{source}(?:\\.([^/.?]+))?\\z")
        @app = Dispatcher.new(defaults[:controller], defaults[:action])
      end

      # Like Journey: keep the token list plus nodes for dynamic segments.
      def self.parse(path)
        tokens = path.split(/(\/|\.|\(|\)|:\w+|\*\w+)/).reject { |t| t.empty? || t == "/" }
        tokens.map do |t|
          case t
          when /\A:/ then Node.new(:SYMBOL, t.to_sym)
          when /\A\*/ then Node.new(:STAR, t.to_sym)
          else t
          end
        end
      end
    end

    class Dispatcher
      attr_reader :controller, :action
      def initialize(controller, action)
        @controller = controller
        @action = action
      end

      # Resolved on first use, like ActionDispatch's controller lookup.
      def controller_class
        return @controller_class if defined?(@controller_class)
        klass = Object
        (Inflector.camelize(@controller.to_s) + "Controller").split("::").each do |c|
          klass = klass.const_defined?(c) ? klass.const_get(c) : nil
          break unless klass
        end
        @controller_class = klass
      end

      def call(request)
        klass = controller_class
        return [404, { "content-type" => "text/plain" }, ["Not Found"]] unless klass
        Minirails.logger.info("Processing by #{klass.name}##{@action} as #{(request.params["format"] || "html").upcase}")
        klass.new.dispatch(@action, request)
      end
    end

    class RouteSet
      attr_reader :routes, :named_routes, :url_helpers
      def initialize
        @routes = []
        @named_routes = {}
        @url_helpers = Module.new
        @scope = []
      end

      def draw(&block)
        Mapper.new(self).instance_eval(&block)
        self
      end

      def recognize(verb, path)
        @routes.each do |route|
          next unless route.verb == verb
          m = route.path_regexp.match(path)
          next unless m
          params = {}
          keys = route.segment_keys
          keys.each_with_index { |k, i| params[k.to_s] = m[i + 1] }
          params["format"] = m[keys.size + 1] if m[keys.size + 1]
          return [route, params]
        end
        nil
      end

      # Rack endpoint: the innermost app of the middleware stack.
      def call(env)
        t0 = Time.now
        request = Request.new(env)
        Minirails.logger.info("Started #{request.verb} \"#{request.path}\" for #{env["REMOTE_ADDR"]}")
        route, path_params = recognize(request.verb, request.path)
        unless route
          Minirails.logger.info("No route matches [#{request.verb}] \"#{request.path}\"")
          return [404, { "content-type" => "text/plain" }, ["Not Found"]]
        end
        path_params.each { |k, v| request.params[k] = v }
        response = route.app.call(request)
        Minirails.logger.info("Completed #{response[0]} in #{((Time.now - t0) * 1000).round}ms")
        response
      end

      def add_route(name, verb, path, defaults, requirements)
        route = Route.new(name, verb, path, defaults, requirements)
        @routes << route
        if name && !@named_routes.key?(name)
          @named_routes[name] = route
          keys = route.segment_keys
          args = keys.map { |k| k.to_s }.join(", ")
          interp = path.sub("(.:format)", "").gsub(/:(\w+)/) { '#{' + $1 + '.to_param}' }
          @url_helpers.module_eval(
            "def #{name}_path(#{args}#{args.empty? ? '' : ', '}options = nil)\n  \"#{interp}\"\nend\n" \
            "def #{name}_url(*args)\n  \"http://example.com\" + #{name}_path(*args)\nend", __FILE__, __LINE__)
        end
        route
      end
    end

    class Mapper
      def initialize(set)
        @set = set
        @path_scope = []   # "/admin", "/users/:user_id"
        @name_scope = []   # "admin", "user"
        @module_scope = [] # controller namespace: "admin"
      end

      def namespace(name, &block)
        @path_scope.push("/#{name}")
        @name_scope.push(name.to_s)
        @module_scope.push(name.to_s)
        instance_eval(&block)
        @module_scope.pop
        @name_scope.pop
        @path_scope.pop
      end

      def prefix_path
        @path_scope.join
      end

      def prefix_name
        @name_scope.empty? ? "" : @name_scope.join("_") + "_"
      end

      def controller_name(res)
        (@module_scope + [res.to_s]).join("/")
      end

      def match(verb, path, options)
        to = options[:to].to_s.split("#")
        @set.add_route(options[:as] ? :"#{prefix_name}#{options[:as]}" : nil, verb,
                       "#{prefix_path}#{path}(.:format)",
                       { :controller => controller_name(to[0]), :action => to[1] },
                       options[:constraints] || {})
      end

      def get(path, options)
        match("GET", path, options)
      end

      def post(path, options)
        match("POST", path, options)
      end

      def resources(name, options = {}, &block)
        only = options[:only] || [:index, :new, :create, :show, :edit, :update, :destroy]
        plural = name.to_s
        singular = Inflector.singularize(plural)
        base = "#{prefix_path}/#{plural}"
        ctrl = controller_name(plural)
        pn = prefix_name
        reqs = options[:constraints] || {}
        set = @set
        add = lambda do |action, verb, path, rname|
          set.add_route(rname ? :"#{pn}#{rname}" : nil, verb, "#{path}(.:format)",
                        { :controller => ctrl, :action => action.to_s }, reqs) if only.include?(action)
        end
        add.call(:index, "GET", base, plural)
        add.call(:create, "POST", base, nil)
        add.call(:new, "GET", "#{base}/new", "new_#{singular}")
        add.call(:edit, "GET", "#{base}/:id/edit", "edit_#{singular}")
        add.call(:show, "GET", "#{base}/:id", singular)
        add.call(:update, "PATCH", "#{base}/:id", nil)
        add.call(:update, "PUT", "#{base}/:id", nil)
        add.call(:destroy, "DELETE", "#{base}/:id", nil)
        if block
          @path_scope.push("/#{plural}/:#{singular}_id")
          @name_scope.push(singular)
          instance_eval(&block)
          @name_scope.pop
          @path_scope.pop
        end
      end

      def root(to)
        match("GET", "/", :to => to, :as => "root")
      end
    end
  end

  # -------------------------------------------------------------- I18n
  module I18n
    @translations = {}
    @load_path = []
    class << self
      attr_reader :translations, :load_path
    end

    def self.store_translations(locale, data)
      tree = (@translations[locale.to_sym] ||= {})
      deep_merge!(tree, deep_symbolize(data))
    end

    def self.deep_symbolize(value)
      case value
      when Hash
        h = {}
        value.each { |k, v| h[k.to_sym] = deep_symbolize(v) }
        h
      when Array then value.map { |v| deep_symbolize(v) }
      when String then value.dup.freeze
      else value
      end
    end

    def self.deep_merge!(target, other)
      other.each do |k, v|
        if target[k].is_a?(Hash) && v.is_a?(Hash)
          deep_merge!(target[k], v)
        else
          target[k] = v
        end
      end
      target
    end

    def self.t(key, locale = :en)
      key.to_s.split(".").inject(@translations[locale]) { |h, k| h && h[k.to_sym] }
    end

    # Like I18n::Backend::Simple#eager_load!: load every file on the load
    # path (Ruby or YAML), gem locales first, then the app's.
    def self.eager_load!
      @load_path.each do |f|
        data = f =~ /\.rb\z/ ? eval(File.read(f), TOPLEVEL_BINDING, f) : Minirails::YAML.load_file(f)
        raise "#{f}: expected a Hash of locales" unless data.is_a?(Hash)
        data.each { |locale, tree| store_translations(locale, tree) }
      end
    end
  end

  # ---------------------------------------------------------------- YAML
  # Pure-Ruby loader for the YAML subset that locale files use (block
  # mappings and sequences, flow sequences, plain/quoted/block scalars,
  # YAML 1.1 core types the way Psych resolves them). Stands in for Psych,
  # which is a C extension and differs between Ruby versions.
  module YAML
    class ParseError < StandardError; end

    def self.load_file(path)
      load(File.read(path), path)
    end

    def self.load(src, path = "(yaml)")
      Parser.new(src, path).parse
    end

    class Parser
      Line = Struct.new(:indent, :text, :lineno)

      def initialize(src, path)
        @path = path
        @raw = src.split("\n", -1)
        @lines = []
        @raw.each_with_index do |l, i|
          next if l =~ /\A\s*(#.*)?\z/ || l =~ /\A(---|\.\.\.)\s*\z/
          stripped = l.lstrip
          @lines << Line.new(l.size - stripped.size, stripped.rstrip, i)
        end
        @pos = 0
      end

      def parse
        return nil if @lines.empty?
        node = parse_node(@lines[0].indent)
        error(@lines[@pos], "unexpected content") if @pos < @lines.size
        node
      end

      private

      def error(line, msg)
        raise ParseError, "#{@path}:#{line ? line.lineno + 1 : "EOF"}: #{msg}"
      end

      def seq_item?(line)
        line.text == "-" || line.text[0, 2] == "- "
      end

      def parse_node(indent)
        seq_item?(@lines[@pos]) ? parse_seq(indent) : parse_map(indent)
      end

      def parse_map(indent)
        h = {}
        while (line = @lines[@pos]) && line.indent == indent && !seq_item?(line)
          key, rest = split_key(line)
          @pos += 1
          h[key] = parse_value(rest, indent, line)
        end
        error(line, "bad indentation") if line && line.indent > indent
        h
      end

      def parse_seq(indent)
        a = []
        while (line = @lines[@pos]) && line.indent == indent && seq_item?(line)
          @pos += 1
          rest = line.text[2..-1].to_s.strip
          a << parse_value(rest, indent, line)
        end
        a
      end

      # Value after "key:" or "- ": inline scalar, block scalar or child node.
      def parse_value(rest, indent, line)
        if rest.empty?
          nxt = @lines[@pos]
          if nxt && (nxt.indent > indent || (nxt.indent == indent && seq_item?(nxt) && !seq_item?(line)))
            parse_node(nxt.indent)
          else
            nil
          end
        elsif rest =~ /\A([|>])([+-]?)\z/
          block_scalar($1, $2, indent, line)
        else
          scalar(rest, line)
        end
      end

      def split_key(line)
        t = line.text
        if t[0, 1] == "\"" || t[0, 1] == "'"
          q = t[0, 1]
          i = 1
          while i < t.size
            ch = t[i, 1]
            if q == "\"" && ch == "\\"
              i += 2
            elsif ch == q && q == "'" && t[i + 1, 1] == "'"
              i += 2
            elsif ch == q
              break
            else
              i += 1
            end
          end
          key = quoted(t[0..i], line)
          rest = t[i + 1..-1].to_s
          error(line, "expected ':' after key") unless rest =~ /\A\s*:(\s+|\z)/
          return [key, strip_comment($').strip]
        end
        error(line, "expected 'key: value'") unless t =~ /\A([^#\s][^:]*?)\s*:(\s+|\z)/
        [plain_key($1), strip_comment($').strip]
      end

      def plain_key(k)
        v = resolve_plain(k)
        v.is_a?(String) || v.is_a?(Symbol) ? v.to_s : v
      end

      def strip_comment(s)
        return s if s[0, 1] == "\"" || s[0, 1] == "'"
        s.sub(/\s+#.*\z/, "")
      end

      def block_scalar(style, chomp, indent, line)
        body = []
        while (nxt = @lines[@pos]) && nxt.indent > indent
          body << nxt
          @pos += 1
        end
        return "" if body.empty?
        base = body.map { |l| l.indent }.min
        # Re-read raw lines so blank lines inside the block are kept.
        raw = @raw[body.first.lineno..body.last.lineno].map { |l| l.strip.empty? ? "" : l[base..-1].rstrip }
        text = style == "|" ? raw.join("\n") : raw.inject("") { |s, l| l.empty? ? s + "\n" : (s.empty? || s[-1, 1] == "\n" ? s + l : s + " " + l) }
        chomp == "-" ? text : text + "\n"
      end

      def scalar(s, line)
        c = s[0, 1]
        return quoted(s, line) if c == "\"" || c == "'"
        return flow_seq(s, line) if c == "["
        if c == "{"
          error(line, "only empty flow mappings are supported") unless s =~ /\A\{\s*\}\z/
          return {}
        end
        resolve_plain(strip_comment(s).strip)
      end

      def quoted(s, line)
        q = s[0, 1]
        error(line, "unterminated string") unless s.size >= 2 && s[-1, 1] == q
        body = s[1..-2]
        return body.gsub("''", "'") if q == "'"
        body.gsub(/\\(u[0-9a-fA-F]{4}|.)/) do
          e = $1
          case e[0, 1]
          when "n" then "\n"
          when "t" then "\t"
          when "0" then "\0"
          when "u" then [e[1..-1].to_i(16)].pack("U")
          else e
          end
        end
      end

      def flow_seq(s, line)
        error(line, "unterminated flow sequence") unless s =~ /\A\[(.*)\]\z/
        inner = $1.strip
        return [] if inner.empty?
        items = []
        cur = "".dup
        q = nil
        inner.each_char do |ch|
          if q
            q = nil if ch == q
            cur << ch
          elsif ch == "\"" || ch == "'"
            q = ch
            cur << ch
          elsif ch == ","
            items << cur.strip
            cur = "".dup
          else
            cur << ch
          end
        end
        items << cur.strip
        items.map { |i| scalar(i, line) }
      end

      # YAML 1.1 plain scalar resolution, as Psych's ScalarScanner does it.
      def resolve_plain(s)
        case s
        when "", "~", /\A(null|Null|NULL)\z/ then nil
        when /\A(yes|Yes|YES|true|True|TRUE|on|On|ON)\z/ then true
        when /\A(no|No|NO|false|False|FALSE|off|Off|OFF)\z/ then false
        when /\A[-+]?(0|[1-9][0-9_]*)\z/ then s.delete("_").to_i
        when /\A[-+]?([0-9][0-9_]*)?\.[0-9]+([eE][-+][0-9]+)?\z/ then s.delete("_").to_f
        when /\A:("|')(.*)\1\z/ then $2.to_sym
        when /\A:[^:\s]+\z/ then s[1..-1].to_sym
        else s
        end
      end
    end
  end

  # --------------------------------------------------------------- Model
  module Model
    class Column
      attr_reader :name, :sql_type, :type, :default, :null, :limit, :precision, :scale, :comment
      def initialize(name, sql_type, default, null, limit)
        @name = name
        @sql_type = sql_type
        @type = sql_type.sub(/\(.*\)/, "").to_sym
        @default = default
        @null = null
        @limit = limit
        @precision = nil
        @scale = nil
        @comment = nil
      end
    end

    class SchemaCache
      attr_reader :columns, :columns_hash, :primary_keys, :indexes, :data_sources
      def initialize
        @columns = {}
        @columns_hash = {}
        @primary_keys = {}
        @indexes = {}
        @data_sources = {}
      end

      def add_table(name, cols, indexes)
        @data_sources[name] = true
        @primary_keys[name] = "id"
        @columns[name] = cols
        h = {}
        cols.each { |c| h[c.name] = c }
        @columns_hash[name] = h.freeze
        @indexes[name] = indexes
      end
    end

    class Reflection
      attr_reader :macro, :name, :options, :active_record, :class_name, :foreign_key, :plural_name
      def initialize(macro, name, options, active_record)
        @macro = macro
        @name = name
        @options = options
        @active_record = active_record
        @class_name = (options[:class_name] || Inflector.camelize(Inflector.singularize(name.to_s))).to_s
        @foreign_key = (options[:foreign_key] || (macro == :belongs_to ? "#{name}_id" : "#{Inflector.underscore(active_record.name)}_id")).to_s
        @plural_name = Inflector.pluralize(name.to_s)
      end
    end

    class Validator
      attr_reader :attributes, :options, :kind
      def initialize(kind, attributes, options)
        @kind = kind
        @attributes = attributes
        @options = options
      end
    end

    class Base
      include Callbacks
      define_callbacks :validation, :save, :create, :update, :destroy, :commit, :initialize, :find
      class_attribute :_reflections, :_validators, :defined_scopes, :table_name_prefix, :abstract
      self._reflections = {}
      self._validators = []
      self.defined_scopes = {}

      @@schema_cache = SchemaCache.new
      def self.schema_cache
        @@schema_cache
      end

      def self.table_name
        @table_name ||= Inflector.underscore(name.split("::").last) + "s"
      end

      def self.columns_hash
        schema_cache.columns_hash[table_name] || {}
      end

      def self.generated_attribute_methods
        @generated_attribute_methods ||= begin
          mod = Module.new
          include mod
          mod
        end
      end

      # Rails >= 7.1 defines attribute methods during eager loading.
      def self.define_attribute_methods
        return if abstract?
        mod = generated_attribute_methods
        columns_hash.each_key do |attr|
          mod.module_eval(
            "def #{attr}; _read_attribute('#{attr}'); end\n" \
            "def #{attr}=(value); _write_attribute('#{attr}', value); end\n" \
            "def #{attr}?; query_attribute('#{attr}'); end\n" \
            "def #{attr}_changed?; attribute_changed?('#{attr}'); end\n" \
            "def #{attr}_was; attribute_was('#{attr}'); end", __FILE__, __LINE__)
        end
      end

      def self.add_reflection(macro, name, options)
        r = Reflection.new(macro, name, options, self)
        refl = _reflections.dup
        refl[name.to_s] = r
        self._reflections = refl
        r
      end

      def self.belongs_to(name, options = {})
        add_reflection(:belongs_to, name, options)
        generated_association_methods.module_eval(
          "def #{name}; association(:#{name}).reader; end\n" \
          "def #{name}=(v); association(:#{name}).writer(v); end\n" \
          "def build_#{name}(*a, &b); association(:#{name}).build(*a, &b); end\n" \
          "def reload_#{name}; association(:#{name}).force_reload_reader; end", __FILE__, __LINE__)
        validates(name, :presence => true) unless options[:optional]
      end

      def self.has_many(name, options = {})
        add_reflection(:has_many, name, options)
        singular = Inflector.singularize(name.to_s)
        generated_association_methods.module_eval(
          "def #{name}; association(:#{name}).reader; end\n" \
          "def #{name}=(v); association(:#{name}).writer(v); end\n" \
          "def #{singular}_ids; association(:#{name}).ids_reader; end\n" \
          "def #{singular}_ids=(ids); association(:#{name}).ids_writer(ids); end", __FILE__, __LINE__)
        set_callback(:destroy, :before, lambda { association(name).handle_dependency }) if options[:dependent]
      end

      def self.has_one(name, options = {})
        add_reflection(:has_one, name, options)
        generated_association_methods.module_eval(
          "def #{name}; association(:#{name}).reader; end\n" \
          "def #{name}=(v); association(:#{name}).writer(v); end", __FILE__, __LINE__)
      end

      def self.generated_association_methods
        @generated_association_methods ||= begin
          mod = Module.new
          include mod
          mod
        end
      end

      def self.scope(name, body)
        s = defined_scopes.dup
        s[name] = body
        self.defined_scopes = s
        Minirails.singleton_class_of(self).send(:define_method, name) { |*args| body.call(*args) }
      end

      def self.validates(*attributes)
        options = attributes.last.is_a?(Hash) ? attributes.pop : {}
        v = _validators.dup
        options.each do |kind, opts|
          next if kind == :if || kind == :unless || kind == :on
          v << Validator.new(kind, attributes, opts.is_a?(Hash) ? opts : {})
        end
        self._validators = v
        set_callback(:validation, :before, lambda { attributes.each { |a| send(a) } })
      end

      def self.before_save(*args, &block); set_callback(:save, :before, *args, &block); end
      def self.after_save(*args, &block); set_callback(:save, :after, *args, &block); end
      def self.before_create(*args, &block); set_callback(:create, :before, *args, &block); end
      def self.after_create(*args, &block); set_callback(:create, :after, *args, &block); end
      def self.after_commit(*args, &block); set_callback(:commit, :after, *args, &block); end
      def self.before_destroy(*args, &block); set_callback(:destroy, :before, *args, &block); end

      def self.enum(name, values)
        mapping = {}
        values.each_with_index { |v, i| mapping[v.to_s] = i }
        mapping.freeze
        Minirails.singleton_class_of(self).send(:define_method, Inflector.pluralize(name.to_s)) { mapping }
        values.each do |v|
          module_eval("def #{v}?; self[:#{name}] == #{mapping[v.to_s]}; end\ndef #{v}!; update!(:#{name} => #{mapping[v.to_s]}); end", __FILE__, __LINE__)
          scope(v.to_sym, lambda { where(name => mapping[v.to_s]) })
        end
      end

      def self.abstract?
        abstract == true
      end

      def self.where(*args)
        Relation.new(self).where(args.first || {})
      end

      def self.order(*args)
        Relation.new(self).order(*args)
      end

      def self.find(id)
        record = new
        record.load_row(id.to_i)
        record
      end

      # Attributes whose reader is the generated attribute method (and not an
      # app method of the same name). Computed lazily, like Rails' caches.
      def self.readable_attributes
        @readable_attributes ||= begin
          mod = generated_attribute_methods
          columns_hash.keys.select do |k|
            begin
              instance_method(k).owner == mod
            rescue NameError
              false
            end
          end
        end
      end

      def initialize(attrs = nil)
        @attributes = {}
        self.class.columns_hash.each { |name, col| @attributes[name] = col.default }
        attrs.each { |k, v| @attributes[k.to_s] = v } if attrs
        @new_record = true
        @destroyed = false
      end

      # Stand-in for a database row: typed values derived from the id.
      def load_row(id)
        @new_record = false
        self.class.columns_hash.each_value do |col|
          @attributes[col.name] = case col.type
            when :integer, :bigint, :references then id * 7 + col.name.size
            when :boolean then id % 2 == 1
            when :datetime then Time.at(1700000000 + id * 3600).utc
            when :decimal then "#{id}.#{col.name.size}"
            else "#{col.name} #{id}"
          end
        end
        @attributes["id"] = id
      end

      def _read_attribute(name); @attributes[name]; end
      def _write_attribute(name, value); @attributes[name] = value; end
      def query_attribute(name); !!@attributes[name]; end
      def attribute_changed?(name); false; end
      def attribute_was(name); @attributes[name]; end
      def new_record?; @new_record; end
      def record_id; @attributes["id"]; end

      def attribute_pairs
        self.class.readable_attributes.map { |k| [k, send(k)] }
      end
    end

    class Relation
      include Enumerable
      def initialize(klass, where = {}, order = [], limit = nil)
        @klass = klass
        @where = where
        @order = order
        @limit = limit
      end

      def where(conditions = {})
        Relation.new(@klass, @where.merge(conditions), @order, @limit)
      end

      def order(*columns)
        Relation.new(@klass, @where, @order + columns, @limit)
      end

      def limit(n)
        Relation.new(@klass, @where, @order, n)
      end

      def to_a
        @records ||= (1..(@limit || 10)).map { |i| @klass.find(i) }
      end

      def each(&block)
        to_a.each(&block)
      end
    end
  end

  # -------------------------------------------------------------- Schema
  module Schema
    class TableDefinition
      attr_reader :name, :columns, :indexes, :options
      def initialize(name, options)
        @name = name
        @options = options
        @columns = []
        @indexes = []
        column("id", "bigint", :null => false)
      end

      %w(string integer boolean datetime text bigint decimal jsonb references).each do |type|
        define_method(type) { |col, *opts| column(col, type, opts.first || {}) }
      end

      def column(name, type, options)
        sql = type == "string" ? "character varying(#{options[:limit] || 255})" : type
        @columns << Model::Column.new(name, sql, options[:default], options.key?(:null) ? options[:null] : true, options[:limit])
      end

      def index(cols, options = {})
        @indexes << [cols, options]
      end
    end

    def self.define(info = {}, &block)
      @version = info[:version]
      instance_eval(&block)
    end

    def self.create_table(name, options = {})
      td = TableDefinition.new(name, options)
      yield td
      Model::Base.schema_cache.add_table(name, td.columns, td.indexes)
    end
  end

  # ---------------------------------------------------------- Controller
  module Controller
    class Base
      include Callbacks
      define_callbacks :process_action
      class_attribute :_helpers, :_layout, :_view_paths, :rescue_handlers, :default_url_options, :_action_methods
      self._helpers = Module.new
      self.rescue_handlers = []
      self._view_paths = []
      self.default_url_options = {}

      def self.before_action(*names, &block)
        options = names.last.is_a?(Hash) ? names.pop : {}
        names.push(block) if block
        names.each { |n| set_callback(:process_action, :before, n, normalize_action_options(options)) }
      end

      def self.after_action(*names, &block)
        options = names.last.is_a?(Hash) ? names.pop : {}
        names.push(block) if block
        names.each { |n| set_callback(:process_action, :after, n, normalize_action_options(options)) }
      end

      def self.skip_before_action(*names)
        names
      end

      def self.normalize_action_options(options)
        o = {}
        o[:if] = [lambda { options[:only].include?(action_name.to_sym) }] if options[:only]
        o[:unless] = [lambda { options[:except].include?(action_name.to_sym) }] if options[:except]
        o
      end

      def self.rescue_from(*klasses, &block)
        options = klasses.last.is_a?(Hash) ? klasses.pop : {}
        handler = options[:with] || block
        h = rescue_handlers.dup
        klasses.each { |k| h << [k.to_s, handler] }
        self.rescue_handlers = h
      end

      def self.helper(*mods)
        mods.each { |m| _helpers.send(:include, m) }
      end

      def self.layout(name)
        self._layout = name
      end

      def self.action_methods
        @action_methods ||= (public_instance_methods(true) - Base.public_instance_methods(true)).map { |m| m.to_s }.freeze
      end

      def self.controller_name
        @controller_name ||= Inflector.underscore(name.sub(/Controller\z/, ""))
      end

      attr_reader :request, :params, :session, :action_name, :status, :response_body, :formats

      def dispatch(action, request)
        @request = request
        @params = request.params
        @session = request.session
        @action_name = action
        @status = 200
        @headers = { "content-type" => "text/html; charset=utf-8" }
        @response_body = nil
        begin
          run_action_callbacks(:before)
          send(action) unless @response_body
          render_default unless @response_body
          run_action_callbacks(:after)
        rescue StandardError => e
          handler = rescue_handler_for(e)
          raise unless handler
          handler.is_a?(Symbol) ? send(handler) : instance_exec(e, &handler)
          render_default unless @response_body
        end
        [@status, @headers, [@response_body]]
      end

      def run_action_callbacks(kind)
        __callbacks[:process_action].each do |cb|
          next unless cb.kind == kind
          next unless cb.if_conditions.all? { |c| instance_exec(&c) }
          next if cb.unless_conditions.any? { |c| instance_exec(&c) }
          f = cb.filter
          if f.is_a?(Symbol)
            send(f) if respond_to?(f, true)
          else
            instance_exec(&f)
          end
          break if @response_body
        end
      end

      def rescue_handler_for(error)
        names = error.class.ancestors.map { |a| a.name }
        rescue_handlers.reverse.each { |(klass_name, handler)| return handler if names.include?(klass_name) }
        nil
      end

      def controller_name
        self.class.controller_name
      end

      def respond_to(*formats)
        @formats = formats
      end

      def render(*args)
        options = args.last.is_a?(Hash) ? args.pop : {}
        @status = 422 if options[:status] == :unprocessable_entity
        render_default
      end

      def redirect_to(target, options = {})
        @status = options[:status] == :see_other ? 303 : 302
        @headers["location"] = target.to_s
        @response_body = "<a href=\"#{View.h(target)}\">redirected</a>"
      end

      def url_for_record(record)
        name = "#{Inflector.underscore(record.class.name)}_path"
        return nil unless respond_to?(name)
        m = method(name)
        # Only the plain member route helper: (id, options = nil).
        return nil unless m.owner == Minirails.application.routes.url_helpers && m.arity == -2
        m.call(record.record_id)
      end

      def render_default
        records = []
        instance_variables.each do |iv|
          v = instance_variable_get(iv)
          if v.is_a?(Model::Relation)
            records.concat(v.to_a)
          elsif v.is_a?(Model::Base)
            records << v
          end
        end
        if @params["format"] == "json"
          @headers["content-type"] = "application/json"
          @response_body = View.render_json(records)
        else
          @response_body = View.render_html(self, records)
        end
      end
    end
  end

  # -------------------------------------------------------------- Request
  class Params < Hash
    def [](key); super(key.to_s); end
    def []=(key, value); super(key.to_s, value); end

    def require(key)
      value = self[key]
      raise ArgumentError, "param is missing or the value is empty: #{key}" if value.nil?
      value
    end

    def permit(*keys)
      permitted = Params.new
      keys.each { |k| permitted[k] = self[k] if key?(k.to_s) }
      permitted
    end
  end

  class Request
    attr_reader :env, :verb, :path, :params, :session, :headers
    def initialize(env)
      @env = env
      @verb = env["REQUEST_METHOD"]
      @path = env["PATH_INFO"]
      @params = Params.new
      @session = {}
      @headers = {}
      env.each { |k, v| @headers[k[5..-1].downcase.tr("_", "-")] = v if k[0, 5] == "HTTP_" }
      parse_query(env["QUERY_STRING"])
      cookie = @headers["cookie"]
      cookie.split("; ").each { |c| k, v = c.split("=", 2); @session[k] = v } if cookie
    end

    def parse_query(qs)
      return if qs.nil? || qs.empty?
      qs.split("&").each do |pair|
        k, v = pair.split("=", 2)
        @params[unescape(k)] = unescape(v.to_s)
      end
    end

    def unescape(s)
      s.tr("+", " ").gsub(/%([0-9a-fA-F]{2})/) { $1.hex.chr }
    end
  end

  class Logger
    attr_reader :lines
    def initialize(max = 200)
      @max = max
      @lines = []
    end

    def info(message)
      @lines << message
      @lines.shift if @lines.size > @max
    end
  end

  def self.logger
    @logger ||= Logger.new
  end

  # ----------------------------------------------------------------- View
  module View
    ESCAPE = { "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;", "'" => "&#39;" }

    def self.format_value(v)
      v.is_a?(Time) ? v.strftime("%Y-%m-%d %H:%M:%S") : v.to_s
    end

    def self.h(v)
      format_value(v).gsub(/[&<>"']/) { |c| ESCAPE[c] }
    end

    def self.render_html(controller, records)
      name = controller.controller_name
      title = I18n.t("#{name}.#{controller.action_name}.title") || I18n.t(name) || name
      title = name unless title.is_a?(String)
      out = []
      out << "<!doctype html><html><head><title>#{h(title)}</title></head><body>"
      out << "<h1>#{h(title)}</h1>"
      records.each do |r|
        out << "<section id=\"#{h(Inflector.underscore(r.class.name))}-#{h(r.record_id)}\"><dl>"
        r.attribute_pairs.each { |(k, v)| out << "<dt>#{h(Inflector.camelize(k))}</dt><dd>#{h(v)}</dd>" }
        link = controller.url_for_record(r)
        out << "<a href=\"#{h(link)}\">Show</a>" if link
        out << "</dl></section>"
      end
      out << "</body></html>"
      out.join("\n")
    end

    def self.render_json(records)
      "[" + records.map { |r| "{" + r.attribute_pairs.map { |(k, v)| "\"#{k}\":#{json_value(v)}" }.join(",") + "}" }.join(",") + "]"
    end

    def self.json_value(v)
      case v
      when nil then "null"
      when true, false, Integer then v.to_s
      else "\"" + format_value(v).gsub(/["\\]/) { |c| "\\" + c } + "\""
      end
    end
  end

  # ------------------------------------------------------- Middleware
  class MiddlewareStack
    class Middleware
      attr_reader :klass, :args, :block
      def initialize(klass, args, block)
        @klass = klass
        @args = args
        @block = block
      end
    end

    attr_reader :middlewares
    def initialize
      @middlewares = []
    end

    def use(klass, *args, &block)
      @middlewares.push(Middleware.new(klass, args, block))
    end

    def insert_before(index, klass, *args, &block)
      i = @middlewares.index { |m| m.klass == index } || 0
      @middlewares.insert(i, Middleware.new(klass, args, block))
    end

    # Build the nested app chain like ActionDispatch::MiddlewareStack#build.
    def build(app)
      @middlewares.reverse.inject(app) { |a, m| m.klass.new(a, *m.args) }
    end
  end

  # ------------------------------------------------------ Initializers
  class Initializer
    attr_reader :name, :context, :options, :block
    def initialize(name, context, options, &block)
      @name = name
      @context = context
      @options = options
      @block = block
    end

    def before; @options[:before]; end
    def after; @options[:after]; end

    def run(*args)
      @context.instance_exec(*args, &@block)
    end
  end

  class Railtie
    @subclasses = []
    class << self
      attr_reader :subclasses
    end

    def self.inherited(base)
      super
      Railtie.subclasses << base
    end

    def self.initializers
      @initializers ||= []
    end

    def self.initializer(name, options = {}, &block)
      initializers << Initializer.new(name, nil, options, &block)
    end

    def self.config
      @config ||= OrderedOptions.new
    end

    def self.railtie_name
      Inflector.underscore(name.split("::").first)
    end
  end

  class Application
    attr_reader :config, :routes, :middleware, :initializers_run, :autoloaders, :loaded_paths

    def initialize(root)
      @root = root
      @config = OrderedOptions.new
      @routes = Routing::RouteSet.new
      @middleware = MiddlewareStack.new
      @initializers_run = []
      @loaded_paths = []
      @autoloaders = {}
    end

    def root
      @root
    end

    # Zeitwerk-style: register an autoload for every app constant, then
    # eager load them by touching each constant.
    def setup_autoloads(dir, namespace = Object)
      Dir[File.join(dir, "*.rb")].sort.each do |file|
        cname = Inflector.camelize(File.basename(file, ".rb"))
        namespace.autoload(cname.to_sym, file)
        @autoloaders[file] = cname
      end
    end

    def eager_load!
      @autoloaders.sort.each { |file, cname| Object.const_get(cname); @loaded_paths << file }
    end

    # After routes: expose URL helpers to controllers and build the Rack app.
    def finalize!
      Controller::Base.send(:include, routes.url_helpers)
      @app = middleware.build(routes)
    end

    def call(env)
      @app.call(env)
    end

    def run_initializers
      Railtie.subclasses.each do |railtie|
        railtie.initializers.each do |init|
          init.run(self)
          @initializers_run << init.name
        end
      end
    end
  end

  class << self
    attr_accessor :application
  end
end

class Object
  def to_param
    to_s
  end
end
