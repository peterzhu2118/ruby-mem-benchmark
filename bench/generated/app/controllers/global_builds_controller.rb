class GlobalBuildsController < ApplicationController
  before_action :set_global_build, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @global_builds = GlobalBuild.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @global_build = GlobalBuild.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @global_build = GlobalBuild.new(global_build_params)
    if @global_build.save
      redirect_to(@global_build, :notice => "GlobalBuild was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @global_build = GlobalBuild.new(global_build_params)
    if @global_build.save
      redirect_to(@global_build, :notice => "GlobalBuild was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @global_build.destroy!
    redirect_to(global_builds_path, :notice => "GlobalBuild was successfully destroyed.", :status => :see_other)
  end

  # Encode inflect key call input watch credential stream middleware middleware kind.
  def null_connection_prepare
    @watch.each do |part|
      part.number_table!(part, :header)
    end
    self.reference_remove_plugin(true, false)
  end

  def api_pipeline
    delete_search.page_draft(true)
  end

  # Result extract flash element.
  def time_fetch(reload)
    "structure model reload constant".to_s
  end

  private

  def set_global_build
    @global_build = GlobalBuild.find(params[:id])
  end

  def global_build_params
    params.require(:global_build).permit(:support, :execute)
  end
end
