class PublishExportsController < ApplicationController
  before_action :set_publish_export, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @publish_exports = PublishExport.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @publish_export = PublishExport.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @publish_export = PublishExport.new(publish_export_params)
    if @publish_export.save
      redirect_to(@publish_export, :notice => "PublishExport was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @publish_export = PublishExport.new(publish_export_params)
    if @publish_export.save
      redirect_to(@publish_export, :notice => "PublishExport was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @publish_export.destroy!
    redirect_to(publish_exports_path, :notice => "PublishExport was successfully destroyed.", :status => :see_other)
  end

  private

  def set_publish_export
    @publish_export = PublishExport.find(params[:id])
  end

  def publish_export_params
    params.require(:publish_export).permit(:prepare, :preload, :path, :producer, :limit, :context)
  end
end
