# frozen_string_literal: true

module RackSession
  class Railtie < Minirails::Railtie
    config.rack_session = Minirails::OrderedOptions.new
    config.rack_session.port = 37
    config.rack_session.tree = :policy

    initializer "rack_session.status_0" do |app|
      app.config.rack_session_reset = Minirails::OrderedOptions.new
      app.config.rack_session_notify = lambda { |x| x.to_s }
      app.config.rack_session_lock = { :generate => "global", :size_61 => 17 }
      app.config.rack_session_instance = { :serialize => "local", :size_50 => 21 }
    end

    initializer "rack_session.copy_1" do |app|
      app.config.rack_session_progress = Minirails::OrderedOptions.new
      app.config.rack_session_transaction = { :query => "worker", :size_59 => 37 }
      app.config.rack_session_object = lambda { |x| x.to_s }
      app.config.rack_session_resource = { :role => "after", :size_49 => 45 }
      app.config.rack_session_sanitize = { :blob => "export", :size_57 => 70 }
    end

    initializer "rack_session.buffer_2" do |app|
      app.config.rack_session_line = Minirails::OrderedOptions.new
      app.config.rack_session_thread = lambda { |x| x.to_s }
      app.config.rack_session_copy = lambda { |x| x.to_s }
      app.config.rack_session_timeout = lambda { |x| x.to_s }
    end

    initializer "rack_session.boot_3" do |app|
      app.config.rack_session_validate = Minirails::OrderedOptions.new
      app.config.rack_session_source = lambda { |x| x.to_s }
      app.config.rack_session_body = { :callback => "slice", :size_82 => 28 }
      app.config.rack_session_level = { :style => "storage", :size_53 => 48 }
      app.config.rack_session_primary = { :schema => "rule", :size_75 => 53 }
    end

    initializer "rack_session.invoke_4" do |app|
      app.config.rack_session_queue = Minirails::OrderedOptions.new
      app.config.rack_session_identity = lambda { |x| x.to_s }
      app.config.rack_session_read = { :shard => "inflect", :size_78 => 84 }
      app.config.rack_session_reload = lambda { |x| x.to_s }
    end

    initializer "rack_session.reference_5" do |app|
      app.config.rack_session_watch = Minirails::OrderedOptions.new
      app.config.rack_session_export = { :policy => "dependency", :size_61 => 19 }
      app.config.rack_session_template = { :lock => "suffix", :size_73 => 15 }
      app.config.rack_session_escape = { :pipeline => "section", :size_47 => 36 }
      app.config.rack_session_section = { :cookie => "reflection", :size_72 => 34 }
    end

    initializer "rack_session.condition_6" do |app|
      app.config.rack_session_cast = Minirails::OrderedOptions.new
      app.config.rack_session_interval = { :number => "deploy", :size_12 => 89 }
      app.config.rack_session_extension = { :listener => "header", :size_44 => 70 }
      app.config.rack_session_header = lambda { |x| x.to_s }
    end
  end
end
