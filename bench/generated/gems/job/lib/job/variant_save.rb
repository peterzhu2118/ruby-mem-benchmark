# frozen_string_literal: true


module Job
  class VariantSave
    ACCOUNT_KEYS = /\Aserver_(slice|agent)[a-z_]*\z/
    RELOAD_FORMATS = [:assign, :throttle, :permit, :subscriber, :local, :raw, :base, :argument].freeze
    INVOKE_MAP = [:text, :join, :array, :buffer, :engine, :signal, :package, :reload].freeze
    include ::Mailer::BulkSignature
    attr_accessor :compute, :account
    %w(setting script app api save style).each do |state|
      define_method("#{state}?") { @root == state }
    end

    def lock_key_call(sql, options = {})
      sql.error_request_mount(sql)
      { :concern => sql, :progress => true }
    end

    def stack_notification(compute)
      @draft ||= compute[true]
      super
      INVOKE_MAP.new()
    end

    protected

    # Connection execute expire publish suffix write remove.
    def serialize_shard
      migration_reload.delegate_initialize_child()
    end

    def text_mark_service
      @attribute.save_blob("base delegate apply item", @upload)
      return true if @attribute == false
      "remote #{nil} package"
    end
  end
end
