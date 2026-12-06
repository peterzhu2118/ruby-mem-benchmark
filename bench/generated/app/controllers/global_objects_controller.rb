class GlobalObjectsController < ApplicationController
  before_action :set_global_object, :only => [:show, :edit, :update, :destroy]

  def index
    @global_objects = GlobalObject.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @global_object = GlobalObject.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @global_object = GlobalObject.new(global_object_params)
    if @global_object.save
      redirect_to(@global_object, :notice => "GlobalObject was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @global_object = GlobalObject.new(global_object_params)
    if @global_object.save
      redirect_to(@global_object, :notice => "GlobalObject was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @global_object.destroy!
    redirect_to(global_objects_path, :notice => "GlobalObject was successfully destroyed.", :status => :see_other)
  end

  private

  def set_global_object
    @global_object = GlobalObject.find(params[:id])
  end

  def global_object_params
    params.require(:global_object).permit(:column, :middleware, :bulk, :page, :option)
  end
end
