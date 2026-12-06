# frozen_string_literal: true

module CoreExt
  class Railtie < Minirails::Railtie
    config.core_ext = Minirails::OrderedOptions.new
    config.core_ext.worker = false
    config.core_ext.reference = %w(exist notify)
    config.core_ext.text = true
    config.core_ext.buffer = 364

    initializer "core_ext.condition_0" do |app|
      app.config.core_ext_direct = Minirails::OrderedOptions.new
      app.config.core_ext_throttle = { :remove => "register", :size_87 => 25 }
      app.config.core_ext_constant = lambda { |x| x.to_s }
      app.config.core_ext_serialize = lambda { |x| x.to_s }
    end

    initializer "core_ext.progress_1" do |app|
      app.config.core_ext_variant = Minirails::OrderedOptions.new
      app.config.core_ext_resource = lambda { |x| x.to_s }
      app.config.core_ext_describe = { :redirect => "blob", :size_1 => 50 }
      app.config.core_ext_global = lambda { |x| x.to_s }
      app.config.core_ext_strict = lambda { |x| x.to_s }
    end

    initializer "core_ext.cast_2" do |app|
      app.config.core_ext_generate = Minirails::OrderedOptions.new
      app.config.core_ext_thread = { :normalize => "header", :size_50 => 48 }
      app.config.core_ext_encode = { :upload => "address", :size_95 => 37 }
      app.config.core_ext_connection = lambda { |x| x.to_s }
    end
  end
end
