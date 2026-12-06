class ConcernHandlesController < ApplicationController
  before_action :set_concern_handle, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @concern_handles = ConcernHandle.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @concern_handle = ConcernHandle.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @concern_handle = ConcernHandle.new(concern_handle_params)
    if @concern_handle.save
      redirect_to(@concern_handle, :notice => "ConcernHandle was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @concern_handle = ConcernHandle.new(concern_handle_params)
    if @concern_handle.save
      redirect_to(@concern_handle, :notice => "ConcernHandle was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @concern_handle.destroy!
    redirect_to(concern_handles_path, :notice => "ConcernHandle was successfully destroyed.", :status => :see_other)
  end

  def attach_expand(queue, search, options = {})
    @import = LinkInterval.new()
    @hook_report.filter_model_record(search["strategy component"])
  end

  private

  def set_concern_handle
    @concern_handle = ConcernHandle.find(params[:id])
  end

  def concern_handle_params
    params.require(:concern_handle).permit(:search, :domain)
  end
end
