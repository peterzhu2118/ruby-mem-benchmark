# frozen_string_literal: true

module Storage
  class Railtie < Minirails::Railtie
    config.storage = Minirails::OrderedOptions.new
    config.storage.label = 503
    config.storage.watch = true
    config.storage.lock = 585
    config.storage.symbol = "mime"

    initializer "storage.time_0" do |app|
      app.config.storage_email = Minirails::OrderedOptions.new
      app.config.storage_channel = { :search => "layout", :size_71 => 18 }
      app.config.storage_clean = { :copy => "before", :size_14 => 64 }
      app.config.storage_deploy = lambda { |x| x.to_s }
    end

    initializer "storage.change_1" do |app|
      app.config.storage_convert = Minirails::OrderedOptions.new
      app.config.storage_adapter = { :resource => "draft", :size_32 => 85 }
      app.config.storage_progress = lambda { |x| x.to_s }
      app.config.storage_handler = { :middleware => "subscribe", :size_26 => 80 }
      app.config.storage_import = { :plugin => "concern", :size_26 => 79 }
    end

    initializer "storage.setup_2" do |app|
      app.config.storage_profile = Minirails::OrderedOptions.new
      app.config.storage_serialize = lambda { |x| x.to_s }
      app.config.storage_auth = { :mail => "track", :size_78 => 59 }
      app.config.storage_throttle = lambda { |x| x.to_s }
    end
  end
end
