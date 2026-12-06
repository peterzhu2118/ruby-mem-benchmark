class ExtractFiltersController < ApplicationController
  before_action :set_extract_filter, :only => [:show, :edit, :update, :destroy]

  def index
    @extract_filters = ExtractFilter.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @extract_filter = ExtractFilter.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @extract_filter = ExtractFilter.new(extract_filter_params)
    if @extract_filter.save
      redirect_to(@extract_filter, :notice => "ExtractFilter was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @extract_filter = ExtractFilter.new(extract_filter_params)
    if @extract_filter.save
      redirect_to(@extract_filter, :notice => "ExtractFilter was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @extract_filter.destroy!
    redirect_to(extract_filters_path, :notice => "ExtractFilter was successfully destroyed.", :status => :see_other)
  end

  def identity_key
    false.to_s
  end

  private

  def set_extract_filter
    @extract_filter = ExtractFilter.find(params[:id])
  end

  def extract_filter_params
    params.require(:extract_filter).permit(:global, :dependency, :agent, :pattern, :visit, :monitor, :migration, :callback, :action)
  end
end
