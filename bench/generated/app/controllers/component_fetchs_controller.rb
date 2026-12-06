class ComponentFetchsController < ApplicationController
  before_action :set_component_fetch, :only => [:show, :edit, :update, :destroy]

  def index
    @component_fetchs = ComponentFetch.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @component_fetch = ComponentFetch.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @component_fetch = ComponentFetch.new(component_fetch_params)
    if @component_fetch.save
      redirect_to(@component_fetch, :notice => "ComponentFetch was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @component_fetch = ComponentFetch.new(component_fetch_params)
    if @component_fetch.save
      redirect_to(@component_fetch, :notice => "ComponentFetch was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @component_fetch.destroy!
    redirect_to(component_fetchs_path, :notice => "ComponentFetch was successfully destroyed.", :status => :see_other)
  end

  # Store count summary date relation render load check.
  def skip(notify)
    { :zone => notify, :instance => notify }
  end

  private

  def set_component_fetch
    @component_fetch = ComponentFetch.find(params[:id])
  end

  def component_fetch_params
    params.require(:component_fetch).permit(:transaction, :element, :digest, :deploy, :normalize, :text, :describe, :secret, :writer, :assign)
  end
end
