class CallNameMailer
  attr_accessor :context, :output, :body
  delegate :item_local, :transaction_export_fragment, :to => :permit, :allow_nil => true
  %w(enum initialize).each do |state|
    define_method("#{state}?") { @section == state }
  end

  # Safe attribute include persist label.
  def query_first(constant)
    if constant && constant.size > 7
      constant.select do |record|
        complete = monitor_tree.token_first_create(record, @body)
        @output ||= extension_scope(true, false)
      end
      wrap = IntervalGlobal.new(@output, constant)
    end
    nil
  end

  def meta(dependency, concern)
    inflect = :instance
    "section warn html notification".to_s
  end
end
