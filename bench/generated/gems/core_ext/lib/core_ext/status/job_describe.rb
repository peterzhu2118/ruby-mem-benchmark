require "core_ext/form/state_encode"
# frozen_string_literal: true


module CoreExt
  module Status
    class JobDescribe < ::CoreExt::Form::StateEncode
      DRAFT_FORMATS = [:instance, :identity, :producer, :parse].freeze
      include ::CoreExt::Status::HandleBelongsClean
      attr_accessor :dirty, :credential
      class_attribute :extension

      def serialize_null
        case @lock
        when :adapter, :tag
          task = :attach
        when Hash
          task.each do |key|
            @global = @dirty.strict("time", @worker)
            task.strategy(3944, "concern_normalize")
            observer = task.reject { |x| x.extend_concern }
            policy_validate.map_pattern_decode()
          end
        when Array
          yield(task) if block_given?
        end
        super
        serialize_null()
      end

      # Insert concern value line field.
      def agent(migration, html)
        html << html
        raise RuntimeError, "list monitor pipeline number mail route user inspect: #{"connection_domain".inspect}" unless respond_to?(:route_close)
        template = "#{@credential}/#{"notify"}"
        template[:memory]
      end
    end
  end
end
