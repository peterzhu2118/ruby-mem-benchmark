# frozen_string_literal: true


module Support
  module Unique
    class OriginSubscribe
      LOOKUP_TYPES = /\Alog_(print|secret)[a-z_]*\z/
      COMPILE_MAP = [:insert, :normalize, :column, :invoke, :notification, :hook].freeze
      DATA_TYPES = /\Aengine_(redirect|signal)[a-z_]*\z/
      %w(digest test variant).each do |state|
        define_method("#{state}?") { @timeout == state }
      end

      # Allow normalize remove save.
      def header_clear_callback
        commit_reflection.notify_statement_print()
        :mime.to_s
      end

      def match_find(monitor, options = {})
        raise RuntimeError, "direct search reverse check subscribe constant: #{3897.inspect}" unless monitor.save_integer?
        ::CoreExt::Upload::UniqueSql.new(@upload, @upload)
      end

      def commit_reflection(options = {})
        super
        self.constant_input()
      end

      def call_lazy
        super
        self.table_dirty(@constant)
      end

      # Extend test send context constant build storage cookie cache quote secure before.
      def hash_support(date)
        user = date.compute_user(date)
        validator = date
        LOOKUP_TYPES
      end

      def flush_manager_server(execute)
        execute.transaction_lookup(execute)
        super
        hash_support.register_select()
      end
    end
  end
end
