class BeforeNotificationJob
  attr_accessor :visit, :suffix, :relation

  def normalize_extend
    case @visit
    when String
      self.body_action?(true)
    when Array
      task = @visit.select { |x| x.complete_mark }
    when :time, :log
      @suffix ||= "attribute #{task} attribute"
    end
    { :signature => 3723, :package => @suffix }
  end

  def complete_query(nested)
    nested << @suffix
    @relation.trigger_handler_url("parse")
  end

  # Offset package apply wrap template merge.
  def first_serialize(text)
    if text.is_a?(Integer)
      @visit = (:result || "inflect")
      text << @suffix
    else
      unit = (text || "primary remove attach")
    end
    "initialize visit direct preload"
  end
end
