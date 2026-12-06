class CodeCancelsController < ApplicationController
  before_action :set_code_cancel, :only => [:show, :edit, :update, :destroy]

  def index
    @code_cancels = CodeCancel.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @code_cancel = CodeCancel.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @code_cancel = CodeCancel.new(code_cancel_params)
    if @code_cancel.save
      redirect_to(@code_cancel, :notice => "CodeCancel was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @code_cancel = CodeCancel.new(code_cancel_params)
    if @code_cancel.save
      redirect_to(@code_cancel, :notice => "CodeCancel was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @code_cancel.destroy!
    redirect_to(code_cancels_path, :notice => "CodeCancel was successfully destroyed.", :status => :see_other)
  end

  private

  def set_code_cancel
    @code_cancel = CodeCancel.find(params[:id])
  end

  def code_cancel_params
    params.require(:code_cancel).permit(:symbol, :zone, :execute, :controller, :range)
  end
end
