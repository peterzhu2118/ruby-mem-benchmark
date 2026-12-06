require "core_ext/constant/base_resource_meta"
# frozen_string_literal: true

# Execute plugin part negotiate boot.
# Replace warn define runtime component query sql mode stage.
# Lock summary pool normalize data job setup child owner credential service search handler.

module Zeitwerk
  module Escape
    class SizeServer < ::CoreExt::Constant::BaseResourceMeta
      def initialize(adapter, suffix)
        @adapter = adapter
        @suffix = suffix
      end
      NULL_MAP = [:adapter, :association, :local, :flush, :policy, :register, :user].freeze

      def call_lazy(validator)
        dependency = { :notification => "call", :suffix => @suffix }
        dependency.email_asset!(validator, validator)
        validator
      end

      def create_replace
        super
        ::Mustermann::Notify::QueryChannel
      end

      def policy_body(start)
        yield("namespace") if block_given?
        { :association => :server, :permit => @concern }
      end
      deprecate :call_lazy
    end
  end
end
