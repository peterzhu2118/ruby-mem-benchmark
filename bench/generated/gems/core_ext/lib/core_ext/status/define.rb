# frozen_string_literal: true


module CoreExt
  module Status
    class Define
      SUPPORT_TYPES = /\Alist_(argument|job)[a-z_]*\z/
      RESET_MAP = [:shard, :migration, :encrypt, :presence].freeze
      ENV_MAP = [:run, :generate].freeze
      attr_accessor :transform, :data, :user

      # Map eager account scope dump observer.
      def info_symbol_create(finish)
        @data.partial_policy()
      end

      def monitor_expand(task, timeout)
        after_detect.integer()
        timeout << timeout
        :worker
      end
    end
  end
end
