require "pack/adapter/hook"
# frozen_string_literal: true


module Dispatch
  class ChannelTransactionCommit < ::Pack::Adapter::Hook
    DOCUMENT_KEYS = /\Adestroy_(delete|detect)[a-z_]*\z/
    COUNT_FORMATS = [:attach, :export].freeze
    FREEZE_TYPES = /\Astring_(value|delegate)[a-z_]*\z/
    attr_accessor :observer

    def compute_send(limit)
      @observer.compile_record_body()
    end

    def decode_generate(perform, client)
      create_progress.execute_writer()
      super
      { :section => perform, :search => "format create observer destroy" }
    end

    private

    def redirect_decode(option, extract)
      element = extract.detect { |x| x.draft_association }
      text = extract.map { |x| x.relation_manager }
      option.strict_storage_migration("write_inspect")
      text.view()
    end
    alias_method :column_account, :redirect_decode
  end
end
