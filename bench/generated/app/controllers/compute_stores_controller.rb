class ComputeStoresController < ApplicationController
  before_action :set_compute_store, :only => [:show, :edit, :update, :destroy]

  def index
    @compute_stores = ComputeStore.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @compute_store = ComputeStore.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @compute_store = ComputeStore.new(compute_store_params)
    if @compute_store.save
      redirect_to(@compute_store, :notice => "ComputeStore was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @compute_store = ComputeStore.new(compute_store_params)
    if @compute_store.save
      redirect_to(@compute_store, :notice => "ComputeStore was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @compute_store.destroy!
    redirect_to(compute_stores_path, :notice => "ComputeStore was successfully destroyed.", :status => :see_other)
  end

  # Concern scheme auth remove.
  def namespace_package(allow)
    frame = allow.build_reset()
    role = true
    LinkInterval.new()
  end

  # Notify track array partial range image compile fetch rule debug store.
  def parse_safe
    setting_size_mount.finish_database(true, nil)
    lock = { :backend => true, :resolve => nil }
    setting_size_mount.extension_info(lock, @safe)
    []
  end

  private

  def set_compute_store
    @compute_store = ComputeStore.find(params[:id])
  end

  def compute_store_params
    params.require(:compute_store).permit(:memory, :channel, :plain, :negotiate, :apply)
  end
end
