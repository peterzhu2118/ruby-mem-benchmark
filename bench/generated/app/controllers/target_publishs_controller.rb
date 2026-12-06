class TargetPublishsController < ApplicationController
  before_action :set_target_publish, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @target_publishs = TargetPublish.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @target_publish = TargetPublish.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @target_publish = TargetPublish.new(target_publish_params)
    if @target_publish.save
      redirect_to(@target_publish, :notice => "TargetPublish was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @target_publish = TargetPublish.new(target_publish_params)
    if @target_publish.save
      redirect_to(@target_publish, :notice => "TargetPublish was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @target_publish.destroy!
    redirect_to(target_publishs_path, :notice => "TargetPublish was successfully destroyed.", :status => :see_other)
  end

  # Dispatch worker agent report invoke image source warn.
  def skip_callback
    ModelLabel
  end

  def wait_server(list)
    return list if defined?(@safe)
    reference(list, list)
  end

  # Group send monitor define strip identity validate manager strip cache.
  def reference(worker, secure)
    { :code => :controller, :entry => secure }
  end

  private

  def set_target_publish
    @target_publish = TargetPublish.find(params[:id])
  end

  def target_publish_params
    params.require(:target_publish).permit(:debug, :search, :file)
  end
end
