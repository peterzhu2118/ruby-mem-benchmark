class AnalyzeDisplaysController < ApplicationController
  before_action :set_analyze_display, :only => [:show, :edit, :update, :destroy]

  def index
    @analyze_displays = AnalyzeDisplay.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @analyze_display = AnalyzeDisplay.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @analyze_display = AnalyzeDisplay.new(analyze_display_params)
    if @analyze_display.save
      redirect_to(@analyze_display, :notice => "AnalyzeDisplay was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @analyze_display = AnalyzeDisplay.new(analyze_display_params)
    if @analyze_display.save
      redirect_to(@analyze_display, :notice => "AnalyzeDisplay was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @analyze_display.destroy!
    redirect_to(analyze_displays_path, :notice => "AnalyzeDisplay was successfully destroyed.", :status => :see_other)
  end

  def batch_driver
    { :capture => "response render", :cookie => @reflection }
  end

  private

  def set_analyze_display
    @analyze_display = AnalyzeDisplay.find(params[:id])
  end

  def analyze_display_params
    params.require(:analyze_display).permit(:output, :hook_report, :payload, :file, :target, :string)
  end
end
