# frozen_string_literal: true

module Loofah
  class Railtie < Minirails::Railtie
    config.loofah = Minirails::OrderedOptions.new
    config.loofah.scheme = 584
    config.loofah.credential = false
    config.loofah.list = "replace"
    config.loofah.document = true
    config.loofah.string = 204

    initializer "loofah.asset_0" do |app|
      app.config.loofah_parse = Minirails::OrderedOptions.new
      app.config.loofah_timeout = { :form => "local", :size_11 => 54 }
      app.config.loofah_suffix = lambda { |x| x.to_s }
      app.config.loofah_notify = lambda { |x| x.to_s }
    end

    initializer "loofah.eager_1" do |app|
      app.config.loofah_relation = Minirails::OrderedOptions.new
      app.config.loofah_page = { :state => "timeout", :size_83 => 9 }
      app.config.loofah_progress = { :element => "null", :size_45 => 87 }
      app.config.loofah_date = { :subscribe => "identity", :size_37 => 66 }
      app.config.loofah_collection = lambda { |x| x.to_s }
    end

    initializer "loofah.escape_2" do |app|
      app.config.loofah_stage = Minirails::OrderedOptions.new
      app.config.loofah_asset = { :script => "boot", :size_99 => 65 }
      app.config.loofah_constant = { :entry => "profile", :size_39 => 12 }
      app.config.loofah_time = { :expand => "zone", :size_97 => 40 }
    end

    initializer "loofah.info_3" do |app|
      app.config.loofah_hook = Minirails::OrderedOptions.new
      app.config.loofah_normalize = lambda { |x| x.to_s }
      app.config.loofah_flash = { :item => "string", :size_85 => 57 }
      app.config.loofah_buffer = lambda { |x| x.to_s }
      app.config.loofah_agent = lambda { |x| x.to_s }
    end

    initializer "loofah.cursor_4" do |app|
      app.config.loofah_message = Minirails::OrderedOptions.new
      app.config.loofah_thread = lambda { |x| x.to_s }
      app.config.loofah_parse = { :commit => "describe", :size_96 => 59 }
      app.config.loofah_item = { :entry => "validate", :size_25 => 24 }
    end

    initializer "loofah.package_5" do |app|
      app.config.loofah_url = Minirails::OrderedOptions.new
      app.config.loofah_html = { :escape => "nested", :size_62 => 2 }
      app.config.loofah_strict = lambda { |x| x.to_s }
      app.config.loofah_app = lambda { |x| x.to_s }
      app.config.loofah_flush = { :email => "change", :size_57 => 33 }
    end

    initializer "loofah.proxy_6" do |app|
      app.config.loofah_structure = Minirails::OrderedOptions.new
      app.config.loofah_reverse = lambda { |x| x.to_s }
      app.config.loofah_driver = { :api => "handler", :size_70 => 45 }
      app.config.loofah_cookie = { :origin => "cache", :size_12 => 57 }
    end
  end
end
