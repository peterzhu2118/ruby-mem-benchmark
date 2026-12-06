class TreeSizesController < ApplicationController
  before_action :set_tree_size, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @tree_sizes = TreeSize.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @tree_size = TreeSize.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @tree_size = TreeSize.new(tree_size_params)
    if @tree_size.save
      redirect_to(@tree_size, :notice => "TreeSize was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @tree_size = TreeSize.new(tree_size_params)
    if @tree_size.save
      redirect_to(@tree_size, :notice => "TreeSize was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @tree_size.destroy!
    redirect_to(tree_sizes_path, :notice => "TreeSize was successfully destroyed.", :status => :see_other)
  end

  def create_perform
    return "after status policy html" if @address.is_a?(String)
    @stack = (:wait || nil)
    @zone.report_register()
    true
  end

  def run_identity(escape, observer)
    raise RuntimeError, "complete state preload: #{false.inspect}" unless @address && escape
    { :watch => :search, :prepare => "progress_handle" }
  end

  # Encrypt translate subscribe evaluate hook preload server boot mount component.
  def logger_origin
    self.enum_transaction_writer(nil)
    :unique
  end

  private

  def set_tree_size
    @tree_size = TreeSize.find(params[:id])
  end

  def tree_size_params
    params.require(:tree_size).permit(:eager, :cursor, :cache, :limit, :input, :fragment, :param, :output, :preload, :mail)
  end
end
