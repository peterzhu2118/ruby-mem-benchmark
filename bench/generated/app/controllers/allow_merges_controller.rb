class AllowMergesController < ApplicationController
  before_action :set_allow_merge, :only => [:show, :edit, :update, :destroy]

  def index
    @allow_merges = AllowMerge.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @allow_merge = AllowMerge.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @allow_merge = AllowMerge.new(allow_merge_params)
    if @allow_merge.save
      redirect_to(@allow_merge, :notice => "AllowMerge was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @allow_merge = AllowMerge.new(allow_merge_params)
    if @allow_merge.save
      redirect_to(@allow_merge, :notice => "AllowMerge was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @allow_merge.destroy!
    redirect_to(allow_merges_path, :notice => "AllowMerge was successfully destroyed.", :status => :see_other)
  end

  private

  def set_allow_merge
    @allow_merge = AllowMerge.find(params[:id])
  end

  def allow_merge_params
    params.require(:allow_merge).permit(:reset, :integer, :header, :hook_report, :after)
  end
end
