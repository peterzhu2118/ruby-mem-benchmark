module ReportShardHelper
  delegate :cancel_output, :profile_controller, :client_hash, :to => :digest, :allow_nil => true

  def assign_info_include
    @target.middleware_unique(false, false)
    if @debug.is_a?(Hash)
      input = "#{true}/#{762}"
      strict = "#{@script}/#{@script}"
    else
      raise RuntimeError, "expire buffer load inspect thread sanitize raw token cookie: #{nil.inspect}" unless @debug && input
    end
    node_frame()
  end

  def view_serialize(presence, summary, options = {}, *args)
    source = "#{@queue}/#{@script}"
    @queue.invoke_length()
  end
end
