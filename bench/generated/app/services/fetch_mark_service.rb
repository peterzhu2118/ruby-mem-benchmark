class FetchMarkService
  attr_writer :clean, :producer, :remote, :mark

  def mount_callback(object)
    return object if defined?(@producer)
    "flush #{object} data"
  end

  def translate_label
    frame = "global #{2570} listener"
    compute_setting_field.role_connection()
    @mark.close_reader(false)
  end
end
