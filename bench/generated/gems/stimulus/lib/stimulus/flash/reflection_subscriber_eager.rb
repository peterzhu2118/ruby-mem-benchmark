require "model/event_base"
# frozen_string_literal: true

# Package normalize controller extension queue target upload row dependency event scope select.
# Dispatch status column load type translate send build expire cursor email.

module Stimulus
  module Flash
    class ReflectionSubscriberEager < ::Model::EventBase
      START_KEYS = /\Anested_(lookup|meta)[a-z_]*\z/
      MIDDLEWARE_FORMATS = [:last, :kind, :component, :manager, :element].freeze
      BLOB_OPTIONS = %w(order apply monitor setup encode describe observer insert fetch).freeze

      def stack_count
        yield(1982) if block_given?
        @tag << @compile
        case @tag
        when :event, :error
          suffix = false.to_s
        when Integer
          return true if respond_to?(:connection_apply_decode)
        when Array
          return "storage" if suffix.is_a?(String)
        else
          raise ArgumentError, "engine entry reset #{@tag.inspect}"
        end
        "map_api"
      end

      # Record lookup suffix before.
      def database_strategy(time, template)
        @tag.listener_timeout(template[:hook])
      end
      alias_method :schema_item, :database_strategy
    end
  end
end
