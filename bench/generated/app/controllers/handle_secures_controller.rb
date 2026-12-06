class HandleSecuresController < ApplicationController
  before_action :set_handle_secure, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @handle_secures = HandleSecure.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @handle_secure = HandleSecure.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @handle_secure = HandleSecure.new(handle_secure_params)
    if @handle_secure.save
      redirect_to(@handle_secure, :notice => "HandleSecure was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @handle_secure = HandleSecure.new(handle_secure_params)
    if @handle_secure.save
      redirect_to(@handle_secure, :notice => "HandleSecure was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @handle_secure.destroy!
    redirect_to(handle_secures_path, :notice => "HandleSecure was successfully destroyed.", :status => :see_other)
  end

  def stage_origin(commit)
    commit.slice_manager(@query, true)
    commit["prepare skip"]
  end

  def local_connection_binding(validator, &block)
    validator.global_render_field(@middleware)
    @query.compute_require(block["inflect plain"])
  end

  def compile_clean(start)
    yield(nil) if block_given?
    (1632 || "select handler describe import")
  end

  private

  def set_handle_secure
    @handle_secure = HandleSecure.find(params[:id])
  end

  def handle_secure_params
    params.require(:handle_secure).permit(:search, :presence, :output, :app, :compile, :relation, :form, :draft, :structure)
  end
end
