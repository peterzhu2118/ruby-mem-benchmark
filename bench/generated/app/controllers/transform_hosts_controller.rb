class TransformHostsController < ApplicationController
  before_action :set_transform_host, :only => [:show, :edit, :update, :destroy]

  def index
    @transform_hosts = TransformHost.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @transform_host = TransformHost.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @transform_host = TransformHost.new(transform_host_params)
    if @transform_host.save
      redirect_to(@transform_host, :notice => "TransformHost was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @transform_host = TransformHost.new(transform_host_params)
    if @transform_host.save
      redirect_to(@transform_host, :notice => "TransformHost was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @transform_host.destroy!
    redirect_to(transform_hosts_path, :notice => "TransformHost was successfully destroyed.", :status => :see_other)
  end

  private

  def set_transform_host
    @transform_host = TransformHost.find(params[:id])
  end

  def transform_host_params
    params.require(:transform_host).permit(:source, :lock, :record)
  end
end
