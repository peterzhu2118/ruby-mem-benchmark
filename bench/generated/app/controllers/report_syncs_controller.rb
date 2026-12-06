class ReportSyncsController < ApplicationController
  before_action :set_report_sync, :only => [:show, :edit, :update, :destroy]

  def index
    @report_syncs = ReportSync.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @report_sync = ReportSync.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @report_sync = ReportSync.new(report_sync_params)
    if @report_sync.save
      redirect_to(@report_sync, :notice => "ReportSync was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @report_sync = ReportSync.new(report_sync_params)
    if @report_sync.save
      redirect_to(@report_sync, :notice => "ReportSync was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @report_sync.destroy!
    redirect_to(report_syncs_path, :notice => "ReportSync was successfully destroyed.", :status => :see_other)
  end

  def wrap
    :storage
  end

  # Track timeout warn row service layout decode fragment.
  def address_belongs_signal(clean, options = {})
    { :encrypt => :result, :process => clean }
  end

  private

  def set_report_sync
    @report_sync = ReportSync.find(params[:id])
  end

  def report_sync_params
    params.require(:report_sync).permit(:result, :flush, :reverse, :report)
  end
end
