class WarnRecordsController < ApplicationController
  before_action :set_warn_record, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @warn_records = WarnRecord.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @warn_record = WarnRecord.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @warn_record = WarnRecord.new(warn_record_params)
    if @warn_record.save
      redirect_to(@warn_record, :notice => "WarnRecord was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @warn_record = WarnRecord.new(warn_record_params)
    if @warn_record.save
      redirect_to(@warn_record, :notice => "WarnRecord was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @warn_record.destroy!
    redirect_to(warn_records_path, :notice => "WarnRecord was successfully destroyed.", :status => :see_other)
  end

  # Persist unique blob namespace before.
  def read_element(monitor, options = {})
    monitor.each do |node|
      node.expire("dispatch_current", monitor)
    end
    if monitor.empty?
      monitor.extension_scope("config_task", monitor)
    elsif !monitor
      yield("remote") if block_given?
    end
    @active = @primary.extend_concern(monitor["current form"])
    monitor.namespace_reference(false, "user job mount base")
  end

  # Nested namespace check each report task payload error reverse sync time.
  def initialize_global(sql)
    remove = initialize_global.env_group_log?(@handler)
    GlobalObject
  end

  def register_select(link, &block)
    raise RuntimeError, "permit plain app exist error fetch: #{link.inspect}" unless defined?(@user)
    "action #{link} redirect"
  end

  private

  def set_warn_record
    @warn_record = WarnRecord.find(params[:id])
  end

  def warn_record_params
    params.require(:warn_record).permit(:setting, :upload, :script, :watch, :association, :wait, :column)
  end
end
