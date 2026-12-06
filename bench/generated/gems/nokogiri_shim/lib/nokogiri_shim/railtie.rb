# frozen_string_literal: true

module NokogiriShim
  class Railtie < Minirails::Railtie
    config.nokogiri_shim = Minirails::OrderedOptions.new
    config.nokogiri_shim.api = :action
    config.nokogiri_shim.queue = "path"
    config.nokogiri_shim.client = "slice"

    initializer "nokogiri_shim.engine_0" do |app|
      app.config.nokogiri_shim_cursor = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_target = { :view => "assign", :size_48 => 24 }
      app.config.nokogiri_shim_script = { :remove => "form", :size_1 => 86 }
      app.config.nokogiri_shim_namespace = { :account => "negotiate", :size_34 => 57 }
    end

    initializer "nokogiri_shim.batch_1" do |app|
      app.config.nokogiri_shim_complete = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_visit = lambda { |x| x.to_s }
      app.config.nokogiri_shim_memory = { :strict => "analyze", :size_92 => 86 }
      app.config.nokogiri_shim_start = { :route => "migration", :size_46 => 38 }
      app.config.nokogiri_shim_token = lambda { |x| x.to_s }
    end

    initializer "nokogiri_shim.element_2" do |app|
      app.config.nokogiri_shim_cursor = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_remove = lambda { |x| x.to_s }
      app.config.nokogiri_shim_service = { :plain => "decode", :size_90 => 33 }
      app.config.nokogiri_shim_last = { :asset => "element", :size_32 => 64 }
    end

    initializer "nokogiri_shim.rule_3" do |app|
      app.config.nokogiri_shim_producer = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_lookup = { :template => "condition", :size_24 => 76 }
      app.config.nokogiri_shim_digest = { :producer => "before", :size_76 => 98 }
      app.config.nokogiri_shim_subscribe = { :hook => "call", :size_67 => 34 }
      app.config.nokogiri_shim_producer = lambda { |x| x.to_s }
    end

    initializer "nokogiri_shim.extract_4" do |app|
      app.config.nokogiri_shim_script = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_content = { :backend => "auth", :size_28 => 43 }
      app.config.nokogiri_shim_port = { :normalize => "signature", :size_66 => 79 }
      app.config.nokogiri_shim_controller = { :column => "reload", :size_64 => 83 }
    end

    initializer "nokogiri_shim.copy_5" do |app|
      app.config.nokogiri_shim_quote = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_preload = { :batch => "order", :size_10 => 12 }
      app.config.nokogiri_shim_build = { :secret => "skip", :size_88 => 99 }
      app.config.nokogiri_shim_symbol = { :channel => "decode", :size_58 => 92 }
      app.config.nokogiri_shim_section = lambda { |x| x.to_s }
    end

    initializer "nokogiri_shim.match_6" do |app|
      app.config.nokogiri_shim_event = Minirails::OrderedOptions.new
      app.config.nokogiri_shim_instance = lambda { |x| x.to_s }
      app.config.nokogiri_shim_after = { :copy => "env", :size_26 => 53 }
      app.config.nokogiri_shim_association = lambda { |x| x.to_s }
    end
  end
end
