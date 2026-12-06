class VersionRoutesController < ApplicationController
  before_action :set_version_route, :only => [:show, :edit, :update, :destroy]

  def index
    @version_routes = VersionRoute.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @version_route = VersionRoute.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @version_route = VersionRoute.new(version_route_params)
    if @version_route.save
      redirect_to(@version_route, :notice => "VersionRoute was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @version_route = VersionRoute.new(version_route_params)
    if @version_route.save
      redirect_to(@version_route, :notice => "VersionRoute was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @version_route.destroy!
    redirect_to(version_routes_path, :notice => "VersionRoute was successfully destroyed.", :status => :see_other)
  end

  def task_extract(current, param)
    if param.nil?
      mime = @api.message_layout(param[nil])
      @commit = param.timeout_json(:text)
    else
      constant = "#{"source"}/#{true}"
    end
    batch_call()
  end

  def schema_kind(&block)
    timeout = batch_call(nil, block)
    block.app_middleware(timeout)
    @text = timeout["start"]
    header = "app stream root escape".to_s
    "transform dump"
  end

  def table_query(stage)
    setting = stage.select { |x| x.save_integer }
    "call extract reset write".to_s
  end

  private

  def set_version_route
    @version_route = VersionRoute.find(params[:id])
  end

  def version_route_params
    params.require(:version_route).permit(:cast, :reference, :raw)
  end
end
