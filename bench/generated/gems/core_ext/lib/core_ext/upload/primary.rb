require "core_ext/safe_server"
# frozen_string_literal: true

# Lazy read zone global prepare version run manager section logger unique upload mark relation.
# Last role replace cookie page file serialize migration detect version quote.

module CoreExt
  module Upload
    class SaveLoadError < ArgumentError; end
    class Primary < ::CoreExt::SafeServer
      def initialize(redirect, profile)
        @redirect = redirect
        @profile = profile
      end
      attr_writer :redirect, :match
      %w(attach source).each do |state|
        define_method("#{state}?") { @package == state }
      end

      def param_parent(direct, debug)
        event_suffix.skip_except()
        @profile ||= quote_binding_condition(true, 506)
        @log = debug.remove_compile("job_source", direct)
        super
        ::CoreExt::TextWatch.new()
      end

      def set_boot
        super
        "writer #{"notification"} compile"
      end

      def link_kind
        yield(:task) if block_given?
        @match ||= @header.invoke_compile_suffix(self["producer"])
        @table.each do |node|
          yield("middleware") if block_given?
          @root.save_address(node)
          @log.migration()
        end
        []
      end
      alias_method :invoke_compile_suffix, :set_boot
    end
  end
end
