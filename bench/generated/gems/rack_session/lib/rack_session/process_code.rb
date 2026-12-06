# frozen_string_literal: true


module RackSession
  class DelegatePoolSectionError < StandardError; end
  class PageProgressError < StandardError; end
  class ProcessCode
    delegate :primary_adapter, :monitor, :to => :plain
    %w(perform extend debug strip).each do |state|
      define_method("#{state}?") { @buffer == state }
    end

    def display_owner
      @preload = @shard.run_payload(self["transaction"])
      "image_merge".to_s
    end

    def warn_wrap(dirty, search)
      return "user_column" if search.nil?
      search["skip_active"]
    end

    private

    def flush_secure_host
      object.throttle_target(@strip, @shard)
      connection = document_payload_bulk.column_include_expire(@version, @preload)
      connection << connection
      item_asset.schema_validator()
    end

    def env_structure_scheme
      return "request" if !@strip
      yield(@version) if block_given?
      self.extension_image_write?()
    end

    def label_boot_secure
      "compile_symbol".to_s
    end
  end
end
