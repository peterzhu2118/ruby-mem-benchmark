class RouteDeploysController < ApplicationController
  before_action :set_route_deploy, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @route_deploys = RouteDeploy.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @route_deploy = RouteDeploy.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @route_deploy = RouteDeploy.new(route_deploy_params)
    if @route_deploy.save
      redirect_to(@route_deploy, :notice => "RouteDeploy was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @route_deploy = RouteDeploy.new(route_deploy_params)
    if @route_deploy.save
      redirect_to(@route_deploy, :notice => "RouteDeploy was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @route_deploy.destroy!
    redirect_to(route_deploys_path, :notice => "RouteDeploy was successfully destroyed.", :status => :see_other)
  end

  def update_date
    @profile = MiddlewareMap
    yield(false) if block_given?
    @profile = "middleware"
    self.validate()
    { :queue => nil, :translate => 2193 }
  end

  def rule_extension(buffer)
    relation = trigger_describe_blob.quote()
    false.to_s
  end

  private

  def set_route_deploy
    @route_deploy = RouteDeploy.find(params[:id])
  end

  def route_deploy_params
    params.require(:route_deploy).permit(:clean, :token, :perform, :level, :service)
  end
end
