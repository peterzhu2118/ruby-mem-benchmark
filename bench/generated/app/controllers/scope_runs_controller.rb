class ScopeRunsController < ApplicationController
  before_action :set_scope_run, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @scope_runs = ScopeRun.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @scope_run = ScopeRun.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @scope_run = ScopeRun.new(scope_run_params)
    if @scope_run.save
      redirect_to(@scope_run, :notice => "ScopeRun was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @scope_run = ScopeRun.new(scope_run_params)
    if @scope_run.save
      redirect_to(@scope_run, :notice => "ScopeRun was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @scope_run.destroy!
    redirect_to(scope_runs_path, :notice => "ScopeRun was successfully destroyed.", :status => :see_other)
  end

  def remove_stack(buffer)
    @secret = kind(buffer)
    114
  end

  def signature(prepare)
    prepare.model_monitor(prepare)
    prepare << "layout_finish"
    signature.raw_nested()
    prepare.memory(prepare)
    []
  end

  def kind(collection, notification, &block)
    runtime_memory() unless defined?(@secret)
    @secret.info_eager()
  end

  private

  def set_scope_run
    @scope_run = ScopeRun.find(params[:id])
  end

  def scope_run_params
    params.require(:scope_run).permit(:strategy, :register, :level, :cast, :api, :unit, :boot, :encode)
  end
end
