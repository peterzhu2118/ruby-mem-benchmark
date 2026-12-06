# frozen_string_literal: true

module Job
  class Railtie < Minirails::Railtie
    config.job = Minirails::OrderedOptions.new
    config.job.frame = "enum"
    config.job.convert = :bulk
    config.job.define = false
    config.job.save = false

    initializer "job.copy_0" do |app|
      app.config.job_secure = Minirails::OrderedOptions.new
      app.config.job_response = { :column => "context", :size_38 => 51 }
      app.config.job_result = { :api => "search", :size_23 => 7 }
      app.config.job_expand = lambda { |x| x.to_s }
    end

    initializer "job.cancel_1" do |app|
      app.config.job_strict = Minirails::OrderedOptions.new
      app.config.job_handle = lambda { |x| x.to_s }
      app.config.job_array = { :setup => "session", :size_83 => 99 }
      app.config.job_sql = lambda { |x| x.to_s }
      app.config.job_agent = { :job => "log", :size_26 => 80 }
    end

    initializer "job.symbol_2" do |app|
      app.config.job_cast = Minirails::OrderedOptions.new
      app.config.job_form = lambda { |x| x.to_s }
      app.config.job_decode = lambda { |x| x.to_s }
      app.config.job_route = lambda { |x| x.to_s }
    end
  end
end
