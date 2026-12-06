# frozen_string_literal: true

module Dispatch
  class Railtie < Minirails::Railtie
    config.dispatch = Minirails::OrderedOptions.new
    config.dispatch.expand = true
    config.dispatch.list = "service"
    config.dispatch.decode = %w(assign field)
    config.dispatch.html = false

    initializer "dispatch.scheme_0" do |app|
      app.config.dispatch_commit = Minirails::OrderedOptions.new
      app.config.dispatch_code = lambda { |x| x.to_s }
      app.config.dispatch_after = { :last => "string", :size_84 => 96 }
      app.config.dispatch_notify = { :commit => "finish", :size_84 => 16 }
    end

    initializer "dispatch.thread_1" do |app|
      app.config.dispatch_domain = Minirails::OrderedOptions.new
      app.config.dispatch_writer = { :queue => "perform", :size_37 => 48 }
      app.config.dispatch_presence = { :owner => "instance", :size_78 => 90 }
      app.config.dispatch_context = { :support => "active", :size_59 => 74 }
      app.config.dispatch_image = lambda { |x| x.to_s }
    end

    initializer "dispatch.run_2" do |app|
      app.config.dispatch_publish = Minirails::OrderedOptions.new
      app.config.dispatch_callback = { :flush => "package", :size_20 => 7 }
      app.config.dispatch_define = lambda { |x| x.to_s }
      app.config.dispatch_nested = { :query => "style", :size_24 => 29 }
    end
  end
end
