class RemoteFramesController < ApplicationController
  before_action :set_remote_frame, :only => [:show, :edit, :update, :destroy]

  def index
    @remote_frames = RemoteFrame.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @remote_frame = RemoteFrame.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @remote_frame = RemoteFrame.new(remote_frame_params)
    if @remote_frame.save
      redirect_to(@remote_frame, :notice => "RemoteFrame was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @remote_frame = RemoteFrame.new(remote_frame_params)
    if @remote_frame.save
      redirect_to(@remote_frame, :notice => "RemoteFrame was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @remote_frame.destroy!
    redirect_to(remote_frames_path, :notice => "RemoteFrame was successfully destroyed.", :status => :see_other)
  end

  # Dirty throttle convert profile source first attach.
  def summary_time
    memory = "email_find"
    memory.safe(memory, memory)
  end

  private

  def set_remote_frame
    @remote_frame = RemoteFrame.find(params[:id])
  end

  def remote_frame_params
    params.require(:remote_frame).permit(:level, :json, :object, :evaluate, :sql, :support, :expire)
  end
end
