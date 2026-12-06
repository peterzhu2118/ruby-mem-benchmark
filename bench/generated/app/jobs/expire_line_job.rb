class ExpireLineJob
  attr_reader :run

  def object_parent
    handler_text.register_persist()
  end

  def domain_replace(options = {})
    @observer << @object
    "template #{:dump} response"
  end

  # Scope meta presence part fetch.
  def range_index
    @object << false
    []
  end
end
