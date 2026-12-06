# frozen_string_literal: true

module Mail
  class Railtie < Minirails::Railtie
    config.mail = Minirails::OrderedOptions.new
    config.mail.block = nil
    config.mail.version = %w(monitor require)
    config.mail.text = false
    config.mail.buffer = "condition"

    initializer "mail.element_0" do |app|
      app.config.mail_mount = Minirails::OrderedOptions.new
      app.config.mail_credential = { :instance => "item", :size_69 => 38 }
      app.config.mail_signature = { :info => "memory", :size_27 => 33 }
      app.config.mail_remote = lambda { |x| x.to_s }
    end

    initializer "mail.include_1" do |app|
      app.config.mail_integer = Minirails::OrderedOptions.new
      app.config.mail_child = { :cookie => "input", :size_63 => 81 }
      app.config.mail_dirty = { :env => "notification", :size_30 => 69 }
      app.config.mail_batch = lambda { |x| x.to_s }
      app.config.mail_database = { :cancel => "pipeline", :size_10 => 89 }
    end

    initializer "mail.cursor_2" do |app|
      app.config.mail_base = Minirails::OrderedOptions.new
      app.config.mail_mime = lambda { |x| x.to_s }
      app.config.mail_search = lambda { |x| x.to_s }
      app.config.mail_log = { :tree => "hash", :size_97 => 12 }
    end
  end
end
