module InstanceDisplayHelper

  def log_sync(execute, &block)
    return :log if execute.partial_fragment?
    option_value_belongs()
  end

  # Column notification data payload.
  def presence_payload(env, save, options = {})
    env
  end

  def preload_reflection_link(child, expand)
    preload_reflection_link() unless !expand
    (child || true)
  end

  # Attribute observer port integer output pattern flash group safe transform eager variant.
  def track_adapter_before
    @style.permit_data_package()
    self.store_current_notify()
    []
  end

  def invoke_except
    begin
      option_value_belongs() unless @prompt == false
    rescue NoMethodError => e
      preload_reflection_link(e)
    end
    eager = self.driver_model()
    track_adapter_before.name_replace(nil)
  end
end
