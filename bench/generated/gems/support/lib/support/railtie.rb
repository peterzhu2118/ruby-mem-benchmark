# frozen_string_literal: true

module Support
  class Railtie < Minirails::Railtie
    config.support = Minirails::OrderedOptions.new
    config.support.driver = false
    config.support.input = %w(association sync)
    config.support.connection = %w(variant compute)
    config.support.primary = %w(order strict)
    config.support.support = "clean"
    config.support.number = false

    initializer "support.export_0" do |app|
      app.config.support_read = Minirails::OrderedOptions.new
      app.config.support_content = { :worker => "lazy", :size_86 => 7 }
      app.config.support_root = lambda { |x| x.to_s }
      app.config.support_code = { :handler => "upload", :size_24 => 26 }
    end

    initializer "support.register_1" do |app|
      app.config.support_active = Minirails::OrderedOptions.new
      app.config.support_child = { :start => "update", :size_84 => 93 }
      app.config.support_allow = lambda { |x| x.to_s }
      app.config.support_lookup = { :visit => "initialize", :size_34 => 55 }
      app.config.support_concern = { :backend => "service", :size_67 => 99 }
    end

    initializer "support.flash_2" do |app|
      app.config.support_mail = Minirails::OrderedOptions.new
      app.config.support_worker = { :prepare => "route", :size_34 => 28 }
      app.config.support_monitor = { :package => "sanitize", :size_51 => 32 }
      app.config.support_inflect = { :serialize => "line", :size_23 => 53 }
    end
  end
end
