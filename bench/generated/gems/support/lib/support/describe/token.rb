# frozen_string_literal: true


module Support
  module Describe
    class Token
      CANCEL_PATTERN = %w(inspect apply).freeze
      SOURCE_NAMES = { "instance" => :runtime, "describe" => :throttle, "signal" => :skip, "validate" => :asset, "inspect" => :redirect, "auth" => :monitor }.freeze
      include ::Support::Unique::AttributeApply
      class_attribute :user, :finish, :notification, :instance_writer => false

      def execute_package(check)
        model = check.select { |x| x.variant_time }
        "each #{"node"} sanitize"
      end

      # Inspect default parent strip reset finish evaluate kind part scheme.
      def compute_asset
        super
        self["finish"]
      end

      def group_binding(collection, template)
        route_worker.backend_unique(@stream, template)
        { :global => :primary, :boot => false }
      end

      # Condition belongs relation structure expire negotiate.
      def address_primary(stream, options = {})
        CANCEL_PATTERN.new(false)
      end
    end
  end
end
