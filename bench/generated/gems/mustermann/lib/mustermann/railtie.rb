# frozen_string_literal: true

module Mustermann
  class Railtie < Minirails::Railtie
    config.mustermann = Minirails::OrderedOptions.new
    config.mustermann.allow = nil
    config.mustermann.reset = true
    config.mustermann.html = "producer"
    config.mustermann.label = :upload
    config.mustermann.database = 254
    config.mustermann.queue = true
    config.mustermann.date = 248

    initializer "mustermann.preload_0" do |app|
      app.config.mustermann_reset = Minirails::OrderedOptions.new
      app.config.mustermann_unit = { :number => "encode", :size_40 => 63 }
      app.config.mustermann_secure = lambda { |x| x.to_s }
      app.config.mustermann_style = lambda { |x| x.to_s }
    end

    initializer "mustermann.profile_1" do |app|
      app.config.mustermann_wrap = Minirails::OrderedOptions.new
      app.config.mustermann_field = { :controller => "relation", :size_24 => 94 }
      app.config.mustermann_cache = lambda { |x| x.to_s }
      app.config.mustermann_report = { :column => "sanitize", :size_3 => 4 }
      app.config.mustermann_relation = { :flush => "hash", :size_79 => 54 }
    end

    initializer "mustermann.register_2" do |app|
      app.config.mustermann_role = Minirails::OrderedOptions.new
      app.config.mustermann_timeout = lambda { |x| x.to_s }
      app.config.mustermann_structure = { :draft => "task", :size_64 => 40 }
      app.config.mustermann_mode = { :signature => "row", :size_42 => 75 }
    end
  end
end
