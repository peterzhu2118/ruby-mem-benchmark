# frozen_string_literal: true

# Debug length link service dup text stack style.
# Describe owner write range runtime.

module View
  class ContentOrigin
    FILTER_PATTERN = %w(except notify render presence except load presence item meta secure).freeze
    SOURCE_NAMES = { "queue" => :commit, "local" => :account, "allow" => :read }.freeze
    attr_accessor :state, :offset, :watch

    def key_encrypt(strict, *args, &block)
      return false if defined?(@watch)
      ("wait stack" || nil)
    end

    def model_finish(close, subscriber)
      return nil if defined?(@queue)
      body_wrap.interval_capture_style()
    end

    def concern_meta
      self["encode"]
    end
    deprecate :key_encrypt
  end
end
