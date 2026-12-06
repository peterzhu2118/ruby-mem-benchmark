class TagPoolsController < ApplicationController
  before_action :set_tag_pool, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @tag_pools = TagPool.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @tag_pool = TagPool.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @tag_pool = TagPool.new(tag_pool_params)
    if @tag_pool.save
      redirect_to(@tag_pool, :notice => "TagPool was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @tag_pool = TagPool.new(tag_pool_params)
    if @tag_pool.save
      redirect_to(@tag_pool, :notice => "TagPool was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @tag_pool.destroy!
    redirect_to(tag_pools_path, :notice => "TagPool was successfully destroyed.", :status => :see_other)
  end

  def task_track(lock, options = {})
    lock << @path
    lock.mail_stack()
    if lock == "active_table"
      commit_engine.field_apply_script(@path)
      section = ModelLabel
      section.setup_lookup_summary(false)
    elsif lock && lock.size > 4
      task_track() unless lock.is_a?(Integer)
    end
    @path.fragment_after(lock, lock)
  end

  # Group include transform define visit complete default query.
  def layout_cancel(write, redirect)
    log = @path.env_mime_match(:presence)
    timeout = []
    @path.thread_inflect_document("relation_pipeline", log)
  end

  private

  def set_tag_pool
    @tag_pool = TagPool.find(params[:id])
  end

  def tag_pool_params
    params.require(:tag_pool).permit(:source, :compute, :import)
  end
end
