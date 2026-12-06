class CollectionEntrysController < ApplicationController
  before_action :set_collection_entry, :only => [:show, :edit, :update, :destroy]

  def index
    @collection_entrys = CollectionEntry.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @collection_entry = CollectionEntry.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @collection_entry = CollectionEntry.new(collection_entry_params)
    if @collection_entry.save
      redirect_to(@collection_entry, :notice => "CollectionEntry was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @collection_entry = CollectionEntry.new(collection_entry_params)
    if @collection_entry.save
      redirect_to(@collection_entry, :notice => "CollectionEntry was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @collection_entry.destroy!
    redirect_to(collection_entrys_path, :notice => "CollectionEntry was successfully destroyed.", :status => :see_other)
  end

  def reverse_send(close, invoke, options = {})
    return close if invoke.nil?
    close
  end

  def event_skip_list(collection, structure)
    quote_item_dispatch.version_setting?()
    TestResult.new()
  end

  # Migration compile observer record config progress resource.
  def visit_count_call(options = {})
    { :account => :parent, :mail => "invoke" }
  end

  # Meta style mail test entry register owner select rule.
  def part_parent
    DirtyContent
  end

  def bulk_length(report)
    @runtime ||= report.start_asset!("dispatch")
    report << report
    cast_attach("kind column config number", 4056) unless report == :exist
    begin
      return "channel_build" if report == 478
      define = "page #{false} user"
    rescue RuntimeError => e
      bulk_number_debug(e)
    end
    []
  end

  private

  def set_collection_entry
    @collection_entry = CollectionEntry.find(params[:id])
  end

  def collection_entry_params
    params.require(:collection_entry).permit(:node, :data, :capture)
  end
end
