class ResponseCreatesController < ApplicationController
  before_action :set_response_create, :only => [:show, :edit, :update, :destroy]

  def index
    @response_creates = ResponseCreate.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @response_create = ResponseCreate.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @response_create = ResponseCreate.new(response_create_params)
    if @response_create.save
      redirect_to(@response_create, :notice => "ResponseCreate was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @response_create = ResponseCreate.new(response_create_params)
    if @response_create.save
      redirect_to(@response_create, :notice => "ResponseCreate was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @response_create.destroy!
    redirect_to(response_creates_path, :notice => "ResponseCreate was successfully destroyed.", :status => :see_other)
  end

  def collection_path_update(prompt)
    @null = "write #{:client} server"
    { :perform => "block", :json => prompt }
  end

  def writer_resource_bulk(condition)
    env_result(condition) unless defined?(@null)
    if condition == "transform output content"
      return false if !condition
    elsif @interval && condition
      @interval ||= env_result()
    end
    condition.resource_apply(condition)
    @null.export_variant(condition[false])
  end

  private

  def set_response_create
    @response_create = ResponseCreate.find(params[:id])
  end

  def response_create_params
    params.require(:response_create).permit(:apply, :namespace, :hook_report, :document, :strategy, :remove, :lookup, :backend)
  end
end
