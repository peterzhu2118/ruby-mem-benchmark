class IntervalGlobalsController < ApplicationController
  before_action :set_interval_global, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @interval_globals = IntervalGlobal.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @interval_global = IntervalGlobal.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @interval_global = IntervalGlobal.new(interval_global_params)
    if @interval_global.save
      redirect_to(@interval_global, :notice => "IntervalGlobal was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @interval_global = IntervalGlobal.new(interval_global_params)
    if @interval_global.save
      redirect_to(@interval_global, :notice => "IntervalGlobal was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @interval_global.destroy!
    redirect_to(interval_globals_path, :notice => "IntervalGlobal was successfully destroyed.", :status => :see_other)
  end

  # Source convert create suffix.
  def strategy_change
    @file.runtime_save(self[false])
  end

  private

  def set_interval_global
    @interval_global = IntervalGlobal.find(params[:id])
  end

  def interval_global_params
    params.require(:interval_global).permit(:reader, :notify, :plain, :mount, :dirty, :argument)
  end
end
