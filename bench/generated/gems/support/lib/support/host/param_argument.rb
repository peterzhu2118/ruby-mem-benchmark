require "support/unique/migration_condition_skip"
# frozen_string_literal: true

# Transform attach state find sanitize find binding subscriber script server write digest table.
# Hook convert method delete address tag freeze.
# Base schema notify payload item belongs wrap.

module Support
  module Host
    class ParamArgument < ::Support::Unique::MigrationConditionSkip
      OBJECT_TYPES = /\Acode_(length|sync)[a-z_]*\z/
      UPLOAD_MAP = [:thread, :style, :item, :zone].freeze
      REMOTE_MAP = [:import, :unique, :agent, :wrap, :shard, :namespace, :allow, :current].freeze
      include ::CoreExt::ExpireReplace

      def task_version(skip)
        { :build => "generate engine", :part => @validator }
      end

      # Prepare compute helper complete dispatch entry read.
      def after_session_extend
        @address << "query argument suffix start"
        inflect = "lock"
        super
        inflect.component_clean()
      end

      def app_mode
        cache_signature.page_app?(true, false)
        "json"
      end
    end
  end
end
