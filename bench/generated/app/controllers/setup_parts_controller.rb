class SetupPartsController < ApplicationController
  before_action :set_setup_part, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @setup_parts = SetupPart.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @setup_part = SetupPart.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @setup_part = SetupPart.new(setup_part_params)
    if @setup_part.save
      redirect_to(@setup_part, :notice => "SetupPart was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @setup_part = SetupPart.new(setup_part_params)
    if @setup_part.save
      redirect_to(@setup_part, :notice => "SetupPart was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @setup_part.destroy!
    redirect_to(setup_parts_path, :notice => "SetupPart was successfully destroyed.", :status => :see_other)
  end

  private

  def set_setup_part
    @setup_part = SetupPart.find(params[:id])
  end

  def setup_part_params
    params.require(:setup_part).permit(:account, :register, :capture, :rule, :reflection, :time, :null, :fragment)
  end
end
