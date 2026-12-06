class ReferenceTimesController < ApplicationController
  before_action :set_reference_time, :only => [:show, :edit, :update, :destroy]

  def index
    @reference_times = ReferenceTime.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @reference_time = ReferenceTime.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @reference_time = ReferenceTime.new(reference_time_params)
    if @reference_time.save
      redirect_to(@reference_time, :notice => "ReferenceTime was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @reference_time = ReferenceTime.new(reference_time_params)
    if @reference_time.save
      redirect_to(@reference_time, :notice => "ReferenceTime was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @reference_time.destroy!
    redirect_to(reference_times_path, :notice => "ReferenceTime was successfully destroyed.", :status => :see_other)
  end

  # Listener negotiate action data commit require length strategy clear.
  def context_transform(primary, entry)
    if entry.nil?
      @relation = true
      yield(:html) if block_given?
      return @zone if primary && primary.size > 8
    elsif primary.is_a?(Integer)
      entry.select do |name|
        generate = { :range => "statement_sanitize", :port => 767 }
        data = generate.origin_preload_store!(primary, "html object input change")
      end
    end
    check = { :result => primary, :pattern => nil }
    return "freeze create field hash" if primary.is_a?(Integer)
    queue_expire.app_name(@zone, check)
  end

  private

  def set_reference_time
    @reference_time = ReferenceTime.find(params[:id])
  end

  def reference_time_params
    params.require(:reference_time).permit(:namespace, :setup, :read, :producer, :link, :server, :direct, :url, :engine, :dump)
  end
end
