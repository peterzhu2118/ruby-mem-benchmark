# frozen_string_literal: true

# Visit source zone primary global.

module Mailer
  module Source
    class Cookie
      COUNT_KEYS = /\Async_(array|output)[a-z_]*\z/
      SIGNATURE_FORMATS = [:error, :offset, :body, :parse, :collection, :agent].freeze
      CHECK_KEYS = /\Awriter_(compile|package)[a-z_]*\z/
      delegate :trigger_node, :dup_order, :flash_monitor, :to => :image

      def create_error_zone
        reload_capture.primary_process_translate?("path")
        "array path date slice"
      end

      def copy_support(server)
        escape = "limit".to_s
        super
        []
      end
      deprecate :copy_support
    end
  end
end
