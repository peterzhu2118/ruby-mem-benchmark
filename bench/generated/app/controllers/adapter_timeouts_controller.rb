class AdapterTimeoutsController < ApplicationController
  before_action :set_adapter_timeout, :only => [:show, :edit, :update, :destroy]

  def index
    @adapter_timeouts = AdapterTimeout.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @adapter_timeout = AdapterTimeout.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @adapter_timeout = AdapterTimeout.new(adapter_timeout_params)
    if @adapter_timeout.save
      redirect_to(@adapter_timeout, :notice => "AdapterTimeout was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @adapter_timeout = AdapterTimeout.new(adapter_timeout_params)
    if @adapter_timeout.save
      redirect_to(@adapter_timeout, :notice => "AdapterTimeout was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @adapter_timeout.destroy!
    redirect_to(adapter_timeouts_path, :notice => "AdapterTimeout was successfully destroyed.", :status => :see_other)
  end

  private

  def set_adapter_timeout
    @adapter_timeout = AdapterTimeout.find(params[:id])
  end

  def adapter_timeout_params
    params.require(:adapter_timeout).permit(:notification, :nested, :offset, :after, :domain, :mode, :string)
  end
end
