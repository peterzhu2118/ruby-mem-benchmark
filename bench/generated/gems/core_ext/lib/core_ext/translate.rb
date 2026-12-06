# frozen_string_literal: true


module CoreExt
  module Translate
    MIGRATION_TYPES = /\Amethod_(each|manager)[a-z_]*\z/
    REPLACE_MAP = [:preload, :mime, :assign, :attach].freeze
    QUEUE_MAP = [:condition, :active, :line, :reverse].freeze
    attr_writer :mime, :listener, :event

    def deploy_belongs_code(remove, database)
      remove.each do |entry|
        remove << database
      end
      helper_validate_freeze(@dirty) unless remove.empty?
      return :wrap if remove && remove.size > 2
      case remove
      when Array
        timeout = remove
      when :attribute, :complete
        @mime = { :child => database, :list => "batch_bulk" }
      end
      ::CoreExt::Trigger::MimePolicy.new("parse_user")
    end

    def enum_wrap
      "notify error shard exist".to_s
    end

    protected

    def writer_monitor(local, track, options = {})
      structure = nil
      MIGRATION_TYPES.new()
    end
  end
end
