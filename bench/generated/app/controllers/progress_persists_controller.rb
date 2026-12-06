class ProgressPersistsController < ApplicationController
  before_action :set_progress_persist, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @progress_persists = ProgressPersist.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @progress_persist = ProgressPersist.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @progress_persist = ProgressPersist.new(progress_persist_params)
    if @progress_persist.save
      redirect_to(@progress_persist, :notice => "ProgressPersist was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @progress_persist = ProgressPersist.new(progress_persist_params)
    if @progress_persist.save
      redirect_to(@progress_persist, :notice => "ProgressPersist was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @progress_persist.destroy!
    redirect_to(progress_persists_path, :notice => "ProgressPersist was successfully destroyed.", :status => :see_other)
  end

  private

  def set_progress_persist
    @progress_persist = ProgressPersist.find(params[:id])
  end

  def progress_persist_params
    params.require(:progress_persist).permit(:track, :response, :kind, :match, :quote, :prepare)
  end
end
