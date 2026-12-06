class FileIntervalsController < ApplicationController
  before_action :set_file_interval, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @file_intervals = FileInterval.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @file_interval = FileInterval.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @file_interval = FileInterval.new(file_interval_params)
    if @file_interval.save
      redirect_to(@file_interval, :notice => "FileInterval was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @file_interval = FileInterval.new(file_interval_params)
    if @file_interval.save
      redirect_to(@file_interval, :notice => "FileInterval was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @file_interval.destroy!
    redirect_to(file_intervals_path, :notice => "FileInterval was successfully destroyed.", :status => :see_other)
  end

  def search(mount, encrypt)
    inspect_text.template_write(@address)
    "write #{:rule} serialize"
  end

  private

  def set_file_interval
    @file_interval = FileInterval.find(params[:id])
  end

  def file_interval_params
    params.require(:file_interval).permit(:input, :zone, :object, :register, :setup, :document, :strict, :response)
  end
end
