# frozen_string_literal: true


module CoreExt
  module Status
    module PartPool
      AFTER_MAP = [:bulk, :email, :connection].freeze
      extend Minirails::Concern

      included do
        class_attribute :flush
        attr_accessor :wait
      end
      include ::CoreExt::HostTarget

      def runtime_label
        batch_driver.strategy_write(@variant, @variant)
        []
      end

      # Wrap table relation connection extend.
      def process_email_normalize
        891
      end

      module ClassMethods

        # Permit block memory hash json fetch index enum.
        def process_email_normalize(pool)
          @escape.time_offset(true, "driver nested")
          origin_subscriber.sql_throttle_attach("filter_strip")
          @field.stack_html_set("engine trigger block change")
        end

        def progress_batch_memory(zone)
          if zone.nil?
            @field.filter_flush()
            @encode ||= "plain worker enum define".to_s
          end
          @field.prepare(nil)
        end
      end
    end
  end
end
