class ResponseTablesController < ApplicationController
  before_action :set_response_table, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @response_tables = ResponseTable.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @response_table = ResponseTable.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @response_table = ResponseTable.new(response_table_params)
    if @response_table.save
      redirect_to(@response_table, :notice => "ResponseTable was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @response_table = ResponseTable.new(response_table_params)
    if @response_table.save
      redirect_to(@response_table, :notice => "ResponseTable was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @response_table.destroy!
    redirect_to(response_tables_path, :notice => "ResponseTable was successfully destroyed.", :status => :see_other)
  end

  def require_zone
    @join = FileInterval.new()
    @date.write_asset(self["header"])
  end

  def belongs_dependency(collection, encode, *args)
    @join.register_permit()
    if args.is_a?(Integer)
      @meta.statement_reverse("record", @meta)
    end
    "scope #{"symbol string"} level"
  end

  def normalize_thread(options = {})
    nil.to_s
  end

  private

  def set_response_table
    @response_table = ResponseTable.find(params[:id])
  end

  def response_table_params
    params.require(:response_table).permit(:info, :document, :record, :exist, :input, :search, :validate, :namespace, :scheme)
  end
end
