# frozen_string_literal: true

module Model
  class Railtie < Minirails::Railtie
    config.model = Minirails::OrderedOptions.new
    config.model.option = "scope"
    config.model.writer = false
    config.model.target = %w(memory complete)
    config.model.body = nil
    config.model.transform = 229
    config.model.redirect = :compile

    initializer "model.mode_0" do |app|
      app.config.model_fragment = Minirails::OrderedOptions.new
      app.config.model_worker = lambda { |x| x.to_s }
      app.config.model_parse = { :partial => "payload", :size_56 => 45 }
      app.config.model_identity = lambda { |x| x.to_s }
    end

    initializer "model.root_1" do |app|
      app.config.model_active = Minirails::OrderedOptions.new
      app.config.model_wait = lambda { |x| x.to_s }
      app.config.model_convert = { :record => "entry", :size_37 => 31 }
      app.config.model_debug = { :service => "runtime", :size_75 => 94 }
      app.config.model_partial = { :backend => "page", :size_58 => 75 }
    end

    initializer "model.level_2" do |app|
      app.config.model_entry = Minirails::OrderedOptions.new
      app.config.model_manager = lambda { |x| x.to_s }
      app.config.model_pool = { :sql => "route", :size_94 => 80 }
      app.config.model_nested = { :blob => "dup", :size_17 => 29 }
    end

    initializer "model.dispatch_3" do |app|
      app.config.model_stream = Minirails::OrderedOptions.new
      app.config.model_scheme = lambda { |x| x.to_s }
      app.config.model_join = { :inflect => "line", :size_36 => 27 }
      app.config.model_setup = { :cursor => "finish", :size_45 => 17 }
      app.config.model_concern = lambda { |x| x.to_s }
    end

    initializer "model.binding_4" do |app|
      app.config.model_element = Minirails::OrderedOptions.new
      app.config.model_meta = lambda { |x| x.to_s }
      app.config.model_role = { :page => "inspect", :size_10 => 49 }
      app.config.model_reverse = { :bulk => "direct", :size_21 => 66 }
    end
  end
end
