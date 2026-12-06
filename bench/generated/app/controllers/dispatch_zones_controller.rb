class DispatchZonesController < ApplicationController
  before_action :set_dispatch_zone, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @dispatch_zones = DispatchZone.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @dispatch_zone = DispatchZone.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @dispatch_zone = DispatchZone.new(dispatch_zone_params)
    if @dispatch_zone.save
      redirect_to(@dispatch_zone, :notice => "DispatchZone was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @dispatch_zone = DispatchZone.new(dispatch_zone_params)
    if @dispatch_zone.save
      redirect_to(@dispatch_zone, :notice => "DispatchZone was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @dispatch_zone.destroy!
    redirect_to(dispatch_zones_path, :notice => "DispatchZone was successfully destroyed.", :status => :see_other)
  end

  private

  def set_dispatch_zone
    @dispatch_zone = DispatchZone.find(params[:id])
  end

  def dispatch_zone_params
    params.require(:dispatch_zone).permit(:param, :credential, :range)
  end
end
