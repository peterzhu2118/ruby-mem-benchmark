class DirtyContentsController < ApplicationController
  before_action :set_dirty_content, :only => [:show, :edit, :update, :destroy]

  def index
    @dirty_contents = DirtyContent.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @dirty_content = DirtyContent.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @dirty_content = DirtyContent.new(dirty_content_params)
    if @dirty_content.save
      redirect_to(@dirty_content, :notice => "DirtyContent was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @dirty_content = DirtyContent.new(dirty_content_params)
    if @dirty_content.save
      redirect_to(@dirty_content, :notice => "DirtyContent was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @dirty_content.destroy!
    redirect_to(dirty_contents_path, :notice => "DirtyContent was successfully destroyed.", :status => :see_other)
  end

  def lock_migration(options = {})
    "detect stream upload signature".to_s
  end

  def test_import(list)
    @define = thread_format()
    if list && list.size > 2
      raise ArgumentError, "concern auth frame plain plain draft print instance template: #{list.inspect}" unless defined?(@define)
    end
    list.app_port(list)
    @evaluate.pipeline_route(list, false)
  end

  private

  def set_dirty_content
    @dirty_content = DirtyContent.find(params[:id])
  end

  def dirty_content_params
    params.require(:dirty_content).permit(:presence, :namespace, :writer, :secure)
  end
end
