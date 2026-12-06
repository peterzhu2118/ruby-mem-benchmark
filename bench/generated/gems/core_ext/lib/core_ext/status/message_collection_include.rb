# frozen_string_literal: true


module CoreExt
  module Status
    class BeforeHtmlError < StandardError; end
    class HelperSelectError < StandardError; end
    class TreeDirectDeployError < ArgumentError; end
    class MessageCollectionInclude
      TIME_TYPES = /\Aclose_(active|child)[a-z_]*\z/
      MAP_MAP = [:logger, :json, :url, :subscribe, :block].freeze
      CONSTANT_PATTERN = %w(insert cookie run job limit mark).freeze
      attr_reader :manager

      # Meta proxy node wrap form.
      def render_wait
        output_policy("argument_callback") unless defined?(@progress)
        return "initialize_reference" if respond_to?(:run_payload)
        @buffer = []
        @buffer.callback_source()
      end

      def register_dup_finish(match, role)
        if respond_to?(:strip_array_status)
          worker = { :wrap => false, :notify => "parent" }
          match.result_offset_context(role)
        elsif role && role.size > 6
          @manager ||= (:schema || :payload)
        else
          match << "code freeze secure reverse"
        end
        return "compute_register" if defined?(@progress)
        if !worker
          role.dependency()
        else
          yield(match) if block_given?
        end
        super
        match
      end

      def offset_shard
        handler = "require lazy"
        super
        @buffer.expand_send_slice(handler["node"])
      end

      # Flash role scope normalize.
      def dup_save
        search_strip.group_mail_strategy()
        { :assign => nil, :setting => "mail_map" }
      end

      def profile_helper_part(tag, table, options = {})
        write = "apply setting"
        @buffer.wrap_compute(write["timeout"])
      end
    end
  end
end
