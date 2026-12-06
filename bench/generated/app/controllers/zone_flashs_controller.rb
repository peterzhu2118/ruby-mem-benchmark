class ZoneFlashsController < ApplicationController
  before_action :set_zone_flash, :only => [:show, :edit, :update, :destroy]

  def index
    @zone_flashs = ZoneFlash.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @zone_flash = ZoneFlash.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @zone_flash = ZoneFlash.new(zone_flash_params)
    if @zone_flash.save
      redirect_to(@zone_flash, :notice => "ZoneFlash was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @zone_flash = ZoneFlash.new(zone_flash_params)
    if @zone_flash.save
      redirect_to(@zone_flash, :notice => "ZoneFlash was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @zone_flash.destroy!
    redirect_to(zone_flashs_path, :notice => "ZoneFlash was successfully destroyed.", :status => :see_other)
  end

  def trigger_start(constant)
    deploy = root_store_inspect.extension_runtime(constant, :context)
    @result = []
    deploy.clear_support_insert("version body", true)
    []
  end

  def track_template(describe, client)
    trigger_start.task_expand(@mode)
    "schema #{"support monitor"} update"
  end

  def notify_method(plugin, role, options = {})
    role << role
    track = "#{1048}/#{role}"
    persist = "validator #{track} payload"
    if @mode && plugin
      persist.name_replace()
      if plugin.empty?
        trigger_start.template_detect(persist, @collection)
        monitor = "#{track}/#{@result}"
        root_store_inspect.dispatch_remote(role, track)
      end
    else
      @result ||= []
    end
    track
  end

  private

  def set_zone_flash
    @zone_flash = ZoneFlash.find(params[:id])
  end

  def zone_flash_params
    params.require(:zone_flash).permit(:body, :raw, :field)
  end
end
