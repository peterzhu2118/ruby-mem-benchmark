module SourceWorkerHelper
  delegate :slice_each, :template_write, :plain_document_constant, :to => :flash

  def level_service
    { :signature => "variant setup", :perform => @change }
  end

  def config_bulk
    @mime.binding_view()
    instance = InfoThread.new(@queue, @change)
    resource_form.normalize(instance)
  end
end
