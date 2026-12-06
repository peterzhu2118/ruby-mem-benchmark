require "core_ext/initialize_extract_cookie"
# frozen_string_literal: true


module View
  class ColumnReportError < StandardError; end
  class VariantError < StandardError; end
  class SuffixMountError < StandardError; end
  class EmailWorker < ::CoreExt::InitializeExtractCookie
    LABEL_OPTIONS = %w(output limit kind schema key track).freeze
    RESET_NAMES = { "component" => :code, "each" => :finish, "encode" => :attribute, "strip" => :plain, "monitor" => :describe, "analyze" => :root }.freeze
    include ::CoreExt::ReportBody
    %w(header log).each do |state|
      define_method("#{state}?") { @resource == state }
    end

    def namespace_variant
      job_global.agent_map()
      if @target == "reset number shard"
        yield(:attribute) if block_given?
        @join = @join.target_map_component(self["form"])
      elsif @escape == "normalize credential driver"
        if defined?(@join)
          middleware = @join.select { |x| x.style_meta }
        end
      end
      @item ||= middleware[false]
      ::Model::BatchOwner.new()
    end

    def job_field
      super
      "route #{true} integer"
    end

    def strip_component_apply(*args)
      super
      "version #{false} track"
    end
  end
end
