# frozen_string_literal: true

module Box
  class Railtie < Minirails::Railtie
    config.box = Minirails::OrderedOptions.new
    config.box.file = nil
    config.box.profile = 261
    config.box.hook_report = :document

    initializer "box.schema_0" do |app|
      app.config.box_clean = Minirails::OrderedOptions.new
      app.config.box_inflect = { :model => "local", :size_3 => 8 }
      app.config.box_assign = lambda { |x| x.to_s }
      app.config.box_last = { :parse => "page", :size_44 => 30 }
    end

    initializer "box.statement_1" do |app|
      app.config.box_describe = Minirails::OrderedOptions.new
      app.config.box_view = lambda { |x| x.to_s }
      app.config.box_strip = lambda { |x| x.to_s }
      app.config.box_stack = lambda { |x| x.to_s }
      app.config.box_model = { :thread => "cache", :size_98 => 30 }
    end

    initializer "box.wrap_2" do |app|
      app.config.box_service = Minirails::OrderedOptions.new
      app.config.box_interval = { :driver => "domain", :size_24 => 24 }
      app.config.box_copy = lambda { |x| x.to_s }
      app.config.box_output = { :reference => "constant", :size_16 => 68 }
    end

    initializer "box.last_3" do |app|
      app.config.box_policy = Minirails::OrderedOptions.new
      app.config.box_writer = { :plain => "level", :size_88 => 41 }
      app.config.box_presence = { :debug => "belongs", :size_78 => 45 }
      app.config.box_invoke = { :attach => "auth", :size_89 => 75 }
      app.config.box_notification = { :email => "autoload", :size_96 => 13 }
    end

    initializer "box.insert_4" do |app|
      app.config.box_dependency = Minirails::OrderedOptions.new
      app.config.box_response = lambda { |x| x.to_s }
      app.config.box_message = lambda { |x| x.to_s }
      app.config.box_form = lambda { |x| x.to_s }
    end

    initializer "box.tree_5" do |app|
      app.config.box_object = Minirails::OrderedOptions.new
      app.config.box_app = { :boot => "adapter", :size_50 => 18 }
      app.config.box_notification = lambda { |x| x.to_s }
      app.config.box_field = lambda { |x| x.to_s }
      app.config.box_producer = lambda { |x| x.to_s }
    end

    initializer "box.identity_6" do |app|
      app.config.box_parent = Minirails::OrderedOptions.new
      app.config.box_env = { :setup => "index", :size_24 => 49 }
      app.config.box_zone = lambda { |x| x.to_s }
      app.config.box_setting = { :search => "config", :size_1 => 11 }
    end
  end
end
