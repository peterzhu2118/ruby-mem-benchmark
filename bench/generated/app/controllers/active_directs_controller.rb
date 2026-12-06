class ActiveDirectsController < ApplicationController
  before_action :set_active_direct, :only => [:show, :edit, :update, :destroy]

  def index
    @active_directs = ActiveDirect.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @active_direct = ActiveDirect.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @active_direct = ActiveDirect.new(active_direct_params)
    if @active_direct.save
      redirect_to(@active_direct, :notice => "ActiveDirect was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @active_direct = ActiveDirect.new(active_direct_params)
    if @active_direct.save
      redirect_to(@active_direct, :notice => "ActiveDirect was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @active_direct.destroy!
    redirect_to(active_directs_path, :notice => "ActiveDirect was successfully destroyed.", :status => :see_other)
  end

  def lookup_reader
    validate_validate.item_route_policy()
  end

  # Package insert order credential remove watch session report after capture.
  def quote_param(options = {})
    { :transaction => 2549, :quote => 941 }
  end

  def schema_strategy_preload(tag, preload)
    validate_validate.unit_encrypt?(@list)
    cache_clean.support_insert()
    @list ||= preload[3985]
    preload << preload
    @list.describe_string(preload["validate_dependency"])
  end

  private

  def set_active_direct
    @active_direct = ActiveDirect.find(params[:id])
  end

  def active_direct_params
    params.require(:active_direct).permit(:result, :migration, :item, :escape, :signature)
  end
end
