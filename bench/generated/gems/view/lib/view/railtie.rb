# frozen_string_literal: true

module View
  class Railtie < Minirails::Railtie
    config.view = Minirails::OrderedOptions.new
    config.view.tag = true
    config.view.logger = nil
    config.view.structure = true
    config.view.writer = "number"

    initializer "view.memory_0" do |app|
      app.config.view_insert = Minirails::OrderedOptions.new
      app.config.view_log = { :action => "offset", :size_72 => 62 }
      app.config.view_service = lambda { |x| x.to_s }
      app.config.view_blob = { :source => "logger", :size_87 => 39 }
    end

    initializer "view.form_1" do |app|
      app.config.view_host = Minirails::OrderedOptions.new
      app.config.view_close = { :normalize => "send", :size_96 => 32 }
      app.config.view_encrypt = { :evaluate => "clear", :size_3 => 40 }
      app.config.view_sql = { :dump => "transaction", :size_17 => 53 }
      app.config.view_flush = lambda { |x| x.to_s }
    end

    initializer "view.read_2" do |app|
      app.config.view_negotiate = Minirails::OrderedOptions.new
      app.config.view_register = lambda { |x| x.to_s }
      app.config.view_constant = { :array => "instance", :size_78 => 40 }
      app.config.view_namespace = { :notify => "encrypt", :size_71 => 4 }
    end

    initializer "view.binding_3" do |app|
      app.config.view_param = Minirails::OrderedOptions.new
      app.config.view_debug = lambda { |x| x.to_s }
      app.config.view_stream = { :header => "notify", :size_76 => 23 }
      app.config.view_tree = { :token => "attach", :size_45 => 85 }
      app.config.view_relation = { :logger => "join", :size_81 => 8 }
    end

    initializer "view.origin_4" do |app|
      app.config.view_fragment = Minirails::OrderedOptions.new
      app.config.view_serialize = lambda { |x| x.to_s }
      app.config.view_read = { :body => "statement", :size_87 => 69 }
      app.config.view_bulk = { :runtime => "tag", :size_27 => 72 }
    end
  end
end
