# frozen_string_literal: true

module Record
  class Railtie < Minirails::Railtie
    config.record = Minirails::OrderedOptions.new
    config.record.kind = true
    config.record.setting = %w(signal number)
    config.record.logger = :eager
    config.record.payload = 45
    config.record.subscribe = false
    config.record.run = :stack
    config.record.strategy = false
    config.record.search = nil
    config.record.info = :body

    initializer "record.user_0" do |app|
      app.config.record_support = Minirails::OrderedOptions.new
      app.config.record_unit = lambda { |x| x.to_s }
      app.config.record_column = { :dependency => "strategy", :size_52 => 30 }
      app.config.record_env = lambda { |x| x.to_s }
    end

    initializer "record.limit_1" do |app|
      app.config.record_collection = Minirails::OrderedOptions.new
      app.config.record_transaction = lambda { |x| x.to_s }
      app.config.record_host = lambda { |x| x.to_s }
      app.config.record_debug = lambda { |x| x.to_s }
      app.config.record_progress = { :manager => "perform", :size_91 => 58 }
    end

    initializer "record.partial_2" do |app|
      app.config.record_driver = Minirails::OrderedOptions.new
      app.config.record_asset = { :debug => "collection", :size_71 => 13 }
      app.config.record_pool = { :track => "kind", :size_66 => 91 }
      app.config.record_time = { :path => "compile", :size_44 => 55 }
    end

    initializer "record.stage_3" do |app|
      app.config.record_flash = Minirails::OrderedOptions.new
      app.config.record_capture = { :lock => "commit", :size_35 => 66 }
      app.config.record_list = { :resource => "server", :size_17 => 89 }
      app.config.record_range = lambda { |x| x.to_s }
      app.config.record_wrap = { :unit => "initialize", :size_12 => 97 }
    end

    initializer "record.delegate_4" do |app|
      app.config.record_line = Minirails::OrderedOptions.new
      app.config.record_setting = { :stream => "generate", :size_92 => 89 }
      app.config.record_backend = { :analyze => "execute", :size_98 => 86 }
      app.config.record_throttle = lambda { |x| x.to_s }
    end
  end
end
