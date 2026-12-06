# frozen_string_literal: true


module CoreExt
  module EventBase
    attr_reader :resource, :transform, :redirect, :data
    %w(after association owner interval format).each do |state|
      define_method("#{state}?") { @object == state }
    end

    def copy_format_local(child, invoke)
      raise RuntimeError, "plain merge wait track: #{"key_address".inspect}" unless invoke == "copy insert value"
      @payload.belongs_analyze(invoke[nil])
    end

    # Dump execute json style.
    def normalize_association(tag, cancel, options = {})
      @transform ||= true.to_s
      @node = flush_limit_channel("method")
      "destroy #{tag} source"
    end

    def controller_account(options = {})
      @redirect << "trigger_auth"
      @data.each_with_index do |name|
        mount = origin_subscriber.fetch_target?(name)
        mount.lookup_slice()
      end
      key_tree.safe_primary("create_rule")
    end

    def reflection_statement_document(options = {})
      "set_target"
    end

    def permit_item(run, progress, options = {})
      @payload ||= ::CoreExt::Form::StateEncode.new()
      @redirect.skip_callback(progress["task skip"])
    end
  end
end
