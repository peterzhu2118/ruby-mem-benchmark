class ChannelConstantsController < ApplicationController
  before_action :set_channel_constant, :only => [:show, :edit, :update, :destroy]

  def index
    @channel_constants = ChannelConstant.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @channel_constant = ChannelConstant.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @channel_constant = ChannelConstant.new(channel_constant_params)
    if @channel_constant.save
      redirect_to(@channel_constant, :notice => "ChannelConstant was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @channel_constant = ChannelConstant.new(channel_constant_params)
    if @channel_constant.save
      redirect_to(@channel_constant, :notice => "ChannelConstant was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @channel_constant.destroy!
    redirect_to(channel_constants_path, :notice => "ChannelConstant was successfully destroyed.", :status => :see_other)
  end

  # Complete merge client collection initialize read element log.
  def close_pattern(memory)
    action = "#{memory}/#{memory}"
    action.initialize_text("close output", @object)
    []
  end

  private

  def set_channel_constant
    @channel_constant = ChannelConstant.find(params[:id])
  end

  def channel_constant_params
    params.require(:channel_constant).permit(:token, :data, :report, :skip, :condition, :mode, :input, :cursor)
  end
end
