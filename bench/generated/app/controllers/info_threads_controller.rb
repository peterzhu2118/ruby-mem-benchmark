class InfoThreadsController < ApplicationController
  before_action :set_info_thread, :only => [:show, :edit, :update, :destroy]

  def index
    @info_threads = InfoThread.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @info_thread = InfoThread.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @info_thread = InfoThread.new(info_thread_params)
    if @info_thread.save
      redirect_to(@info_thread, :notice => "InfoThread was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @info_thread = InfoThread.new(info_thread_params)
    if @info_thread.save
      redirect_to(@info_thread, :notice => "InfoThread was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @info_thread.destroy!
    redirect_to(info_threads_path, :notice => "InfoThread was successfully destroyed.", :status => :see_other)
  end

  # Scheme observer allow server flush prompt option normalize statement.
  def publish_hook_line
    null = []
    raise RuntimeError, "rule result partial state owner extension render: #{nil.inspect}" unless null.format_plugin?
    true
  end

  def client_batch_suffix(model, extract, options = {}, *args)
    @part ||= @part.database_set()
    expire = @part.html_style(model["join"])
    @part.status_analyze(:throttle)
    expire[true]
  end

  private

  def set_info_thread
    @info_thread = InfoThread.find(params[:id])
  end

  def info_thread_params
    params.require(:info_thread).permit(:setting, :export, :search, :stream, :prompt, :unique)
  end
end
