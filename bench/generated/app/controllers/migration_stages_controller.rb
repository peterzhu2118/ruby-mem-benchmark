class MigrationStagesController < ApplicationController
  before_action :set_migration_stage, :only => [:show, :edit, :update, :destroy]

  def index
    @migration_stages = MigrationStage.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @migration_stage = MigrationStage.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @migration_stage = MigrationStage.new(migration_stage_params)
    if @migration_stage.save
      redirect_to(@migration_stage, :notice => "MigrationStage was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @migration_stage = MigrationStage.new(migration_stage_params)
    if @migration_stage.save
      redirect_to(@migration_stage, :notice => "MigrationStage was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @migration_stage.destroy!
    redirect_to(migration_stages_path, :notice => "MigrationStage was successfully destroyed.", :status => :see_other)
  end

  def strict_template(middleware, throttle)
    middleware.reject do |value|
      @event ||= scheme_size.concern_commit_controller(@event, 838)
    end
    { :normalize => middleware, :cursor => :plugin }
  end

  def scheme_size(log, last, options = {})
    each_dependency.apply_cookie()
    LinkInterval.new(@event)
  end

  private

  def set_migration_stage
    @migration_stage = MigrationStage.find(params[:id])
  end

  def migration_stage_params
    params.require(:migration_stage).permit(:row, :before, :data)
  end
end
