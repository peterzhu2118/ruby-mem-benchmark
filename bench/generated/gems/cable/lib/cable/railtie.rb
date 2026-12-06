# frozen_string_literal: true

module Cable
  class Railtie < Minirails::Railtie
    config.cable = Minirails::OrderedOptions.new
    config.cable.service = "statement"
    config.cable.string = nil
    config.cable.content = nil
    config.cable.track = nil
    config.cable.event = :exist
    config.cable.dump = false

    initializer "cable.package_0" do |app|
      app.config.cable_generate = Minirails::OrderedOptions.new
      app.config.cable_nested = lambda { |x| x.to_s }
      app.config.cable_direct = { :after => "url", :size_24 => 71 }
      app.config.cable_pipeline = lambda { |x| x.to_s }
    end

    initializer "cable.redirect_1" do |app|
      app.config.cable_primary = Minirails::OrderedOptions.new
      app.config.cable_resource = { :flush => "direct", :size_50 => 87 }
      app.config.cable_plugin = { :allow => "normalize", :size_9 => 21 }
      app.config.cable_group = { :date => "escape", :size_50 => 28 }
      app.config.cable_section = { :integer => "attach", :size_53 => 40 }
    end

    initializer "cable.invoke_2" do |app|
      app.config.cable_column = Minirails::OrderedOptions.new
      app.config.cable_current = { :listener => "report", :size_80 => 87 }
      app.config.cable_base = { :primary => "local", :size_15 => 10 }
      app.config.cable_route = lambda { |x| x.to_s }
    end

    initializer "cable.permit_3" do |app|
      app.config.cable_logger = Minirails::OrderedOptions.new
      app.config.cable_input = lambda { |x| x.to_s }
      app.config.cable_proxy = lambda { |x| x.to_s }
      app.config.cable_observer = { :constant => "profile", :size_32 => 37 }
      app.config.cable_list = { :code => "expire", :size_40 => 14 }
    end

    initializer "cable.remote_4" do |app|
      app.config.cable_base = Minirails::OrderedOptions.new
      app.config.cable_persist = { :serialize => "list", :size_42 => 8 }
      app.config.cable_negotiate = { :plugin => "schema", :size_19 => 35 }
      app.config.cable_argument = lambda { |x| x.to_s }
    end
  end
end
