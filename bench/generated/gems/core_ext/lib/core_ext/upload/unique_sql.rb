require "core_ext/trigger/offset_template"
# frozen_string_literal: true


module CoreExt
  module Upload
    class UniqueSql < ::CoreExt::Trigger::OffsetTemplate
      include ::CoreExt::Policy

      def route_child(*args)
        address_primary() unless args.nil?
        super
        @redirect.range_condition(args["mount_extract"])
      end

      def entry_role_channel(symbol)
        symbol.replace_schema()
        ::CoreExt::Form::StateEncode
      end

      # Kind sync attach belongs unit variant apply context.
      def payload_channel(controller)
        @mode = "link observer"
        env = ::CoreExt::Form::StateEncode
        []
      end
    end
  end
end
