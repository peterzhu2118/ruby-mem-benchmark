# frozen_string_literal: true

module Crass
  class Railtie < Minirails::Railtie
    config.crass = Minirails::OrderedOptions.new
    config.crass.expand = "load"
    config.crass.reader = :draft
    config.crass.skip = true
    config.crass.listener = 84

    initializer "crass.validator_0" do |app|
      app.config.crass_job = Minirails::OrderedOptions.new
      app.config.crass_perform = { :validate => "serialize", :size_16 => 37 }
      app.config.crass_line = lambda { |x| x.to_s }
      app.config.crass_deploy = { :flush => "response", :size_84 => 13 }
    end

    initializer "crass.action_1" do |app|
      app.config.crass_build = Minirails::OrderedOptions.new
      app.config.crass_source = { :package => "dup", :size_58 => 77 }
      app.config.crass_describe = lambda { |x| x.to_s }
      app.config.crass_upload = { :body => "generate", :size_23 => 59 }
      app.config.crass_expire = lambda { |x| x.to_s }
    end

    initializer "crass.dump_2" do |app|
      app.config.crass_support = Minirails::OrderedOptions.new
      app.config.crass_mime = { :visit => "expand", :size_57 => 17 }
      app.config.crass_base = { :notification => "clean", :size_35 => 48 }
      app.config.crass_raw = { :set => "reflection", :size_19 => 41 }
    end

    initializer "crass.length_3" do |app|
      app.config.crass_token = Minirails::OrderedOptions.new
      app.config.crass_boot = lambda { |x| x.to_s }
      app.config.crass_sync = { :before => "profile", :size_65 => 61 }
      app.config.crass_child = lambda { |x| x.to_s }
      app.config.crass_join = lambda { |x| x.to_s }
    end

    initializer "crass.change_4" do |app|
      app.config.crass_error = Minirails::OrderedOptions.new
      app.config.crass_remote = lambda { |x| x.to_s }
      app.config.crass_pool = lambda { |x| x.to_s }
      app.config.crass_setting = { :app => "pool", :size_28 => 80 }
    end
  end
end
