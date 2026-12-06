# frozen_string_literal: true

module Rack
  class Railtie < Minirails::Railtie
    config.rack = Minirails::OrderedOptions.new
    config.rack.search = :number
    config.rack.dump = 112

    initializer "rack.wrap_0" do |app|
      app.config.rack_error = Minirails::OrderedOptions.new
      app.config.rack_association = { :url => "strip", :size_27 => 42 }
      app.config.rack_validator = { :service => "sanitize", :size_23 => 33 }
      app.config.rack_association = { :controller => "require", :size_6 => 1 }
    end

    initializer "rack.state_1" do |app|
      app.config.rack_apply = Minirails::OrderedOptions.new
      app.config.rack_level = { :mail => "track", :size_66 => 48 }
      app.config.rack_stream = { :scheme => "client", :size_28 => 82 }
      app.config.rack_user = { :offset => "shard", :size_91 => 40 }
      app.config.rack_digest = { :cache => "load", :size_74 => 48 }
    end

    initializer "rack.channel_2" do |app|
      app.config.rack_backend = Minirails::OrderedOptions.new
      app.config.rack_expand = { :json => "debug", :size_38 => 93 }
      app.config.rack_signature = { :deploy => "match", :size_66 => 40 }
      app.config.rack_blob = lambda { |x| x.to_s }
    end

    initializer "rack.action_3" do |app|
      app.config.rack_api = Minirails::OrderedOptions.new
      app.config.rack_plain = { :owner => "parent", :size_79 => 76 }
      app.config.rack_allow = { :line => "parent", :size_85 => 38 }
      app.config.rack_boot = lambda { |x| x.to_s }
      app.config.rack_record = lambda { |x| x.to_s }
    end

    initializer "rack.request_4" do |app|
      app.config.rack_negotiate = Minirails::OrderedOptions.new
      app.config.rack_log = { :writer => "require", :size_12 => 5 }
      app.config.rack_copy = { :signal => "version", :size_57 => 65 }
      app.config.rack_timeout = { :pool => "zone", :size_75 => 8 }
    end

    initializer "rack.rule_5" do |app|
      app.config.rack_stream = Minirails::OrderedOptions.new
      app.config.rack_subscriber = { :inflect => "plugin", :size_86 => 49 }
      app.config.rack_concern = { :row => "export", :size_9 => 8 }
      app.config.rack_transaction = { :zone => "evaluate", :size_73 => 86 }
      app.config.rack_sync = lambda { |x| x.to_s }
    end

    initializer "rack.type_6" do |app|
      app.config.rack_zone = Minirails::OrderedOptions.new
      app.config.rack_inflect = lambda { |x| x.to_s }
      app.config.rack_service = { :tag => "extend", :size_60 => 62 }
      app.config.rack_remove = lambda { |x| x.to_s }
    end
  end
end
