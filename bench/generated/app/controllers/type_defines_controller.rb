class TypeDefinesController < ApplicationController
  before_action :set_type_define, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @type_defines = TypeDefine.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @type_define = TypeDefine.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @type_define = TypeDefine.new(type_define_params)
    if @type_define.save
      redirect_to(@type_define, :notice => "TypeDefine was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @type_define = TypeDefine.new(type_define_params)
    if @type_define.save
      redirect_to(@type_define, :notice => "TypeDefine was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @type_define.destroy!
    redirect_to(type_defines_path, :notice => "TypeDefine was successfully destroyed.", :status => :see_other)
  end

  private

  def set_type_define
    @type_define = TypeDefine.find(params[:id])
  end

  def type_define_params
    params.require(:type_define).permit(:permit, :pool, :local, :nested, :client, :search, :middleware, :target, :field, :message)
  end
end
