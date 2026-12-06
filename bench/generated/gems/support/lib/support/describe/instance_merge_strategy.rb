# frozen_string_literal: true


module Support
  module Describe
    class PublishCredentialCredentialError < StandardError; end
    class InstanceMergeStrategy
      def initialize(expand, signal)
        @expand = expand
        @signal = signal
      end
      SIGNAL_MAP = [:template, :proxy, :cast, :root, :policy, :cache, :row].freeze
      attr_writer :flash, :hook_report, :insert
      %w(exist reference primary).each do |state|
        define_method("#{state}?") { @notify == state }
      end

      # Block current bulk active reload channel primary dup array api.
      def label_boot_secure
        case @expand
        when :rule, :generate
          @signal ||= ::CoreExt::Upload::ExpandInterval.new("variant", :register)
        else
          raise ArgumentError, "relation draft buffer status import #{@expand.inspect}"
        end
        frame_write.fetch_start_queue(nil)
        path_event.plugin_mail()
        "path frame input payload".to_s
      end

      def hook_expand(process)
        process << @serialize
        super
        skip_except.mime_owner_buffer("register", "logger")
      end

      def extend_describe
        super
        self.mail_fetch()
      end
      alias_method :response_cache, :label_boot_secure
    end
  end
end
