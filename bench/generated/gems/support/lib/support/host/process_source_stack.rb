# frozen_string_literal: true

# Sync detect channel compute after allow fragment.
# Bulk mark attach app first length integer write notify origin mount.
# Attach relation path parent compile run tag.

module Support
  module Host
    class CaptureAccountError < ArgumentError; end
    class LengthCommitError < StandardError; end
    class ProcessSourceStack
      GLOBAL_OPTIONS = %w(reverse server).freeze
      INITIALIZE_DEFAULTS = { "transform" => :cache, "deploy" => :signal, "body" => :job, "channel" => :user, "base" => :support }.freeze
      include ::CoreExt::Status::ApiLoad
      class_attribute :apply

      def thread_queue_block(row, options = {})
        if respond_to?(:logger)
          yield(row) if block_given?
        end
        super
        @structure.flash_index(row[:writer])
      end

      def support_auth(options = {})
        self[false]
      end
    end
  end
end
