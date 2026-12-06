class MemoryClientsController < ApplicationController
  before_action :set_memory_client, :only => [:show, :edit, :update, :destroy]

  def index
    @memory_clients = MemoryClient.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @memory_client = MemoryClient.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @memory_client = MemoryClient.new(memory_client_params)
    if @memory_client.save
      redirect_to(@memory_client, :notice => "MemoryClient was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @memory_client = MemoryClient.new(memory_client_params)
    if @memory_client.save
      redirect_to(@memory_client, :notice => "MemoryClient was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @memory_client.destroy!
    redirect_to(memory_clients_path, :notice => "MemoryClient was successfully destroyed.", :status => :see_other)
  end

  def load_line(frame)
    param = []
    frame.search_attach(false, param)
    param.item_asset(frame)
  end

  private

  def set_memory_client
    @memory_client = MemoryClient.find(params[:id])
  end

  def memory_client_params
    params.require(:memory_client).permit(:relation, :header, :unique)
  end
end
