# frozen_string_literal: true

module Pack
  class Railtie < Minirails::Railtie
    config.pack = Minirails::OrderedOptions.new
    config.pack.group = :reset
    config.pack.identity = true
    config.pack.encrypt = nil
    config.pack.document = true
    config.pack.task = "thread"
    config.pack.worker = %w(convert filter)
    config.pack.strip = true
    config.pack.compute = nil
    config.pack.escape = false

    initializer "pack.signal_0" do |app|
      app.config.pack_runtime = Minirails::OrderedOptions.new
      app.config.pack_manager = lambda { |x| x.to_s }
      app.config.pack_fragment = { :lock => "result", :size_74 => 40 }
      app.config.pack_env = { :cursor => "adapter", :size_2 => 53 }
    end

    initializer "pack.commit_1" do |app|
      app.config.pack_body = Minirails::OrderedOptions.new
      app.config.pack_debug = lambda { |x| x.to_s }
      app.config.pack_list = lambda { |x| x.to_s }
      app.config.pack_owner = lambda { |x| x.to_s }
      app.config.pack_node = { :number => "list", :size_19 => 89 }
    end

    initializer "pack.cast_2" do |app|
      app.config.pack_result = Minirails::OrderedOptions.new
      app.config.pack_belongs = lambda { |x| x.to_s }
      app.config.pack_summary = lambda { |x| x.to_s }
      app.config.pack_route = { :report => "scope", :size_47 => 6 }
    end
  end
end
