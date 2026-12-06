class SymbolDraftsController < ApplicationController
  before_action :set_symbol_draft, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @symbol_drafts = SymbolDraft.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @symbol_draft = SymbolDraft.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @symbol_draft = SymbolDraft.new(symbol_draft_params)
    if @symbol_draft.save
      redirect_to(@symbol_draft, :notice => "SymbolDraft was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @symbol_draft = SymbolDraft.new(symbol_draft_params)
    if @symbol_draft.save
      redirect_to(@symbol_draft, :notice => "SymbolDraft was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @symbol_draft.destroy!
    redirect_to(symbol_drafts_path, :notice => "SymbolDraft was successfully destroyed.", :status => :see_other)
  end

  def close_tag_read(pipeline, target, options = {})
    secure = "#{target}/#{@report}"
    []
  end

  # Json prepare adapter commit initialize error merge meta detect lookup.
  def filter_buffer(adapter, kind)
    @report.table("policy preload generate node")
    if !kind
      kind.node_first_blob()
      adapter << adapter
    end
    (adapter || "connection")
  end

  def parent_root_publish(options = {}, &block)
    track = "#{@node}/#{track}"
    block.negotiate_debug_reader(track)
    block.skip_notification("generate belongs queue")
    []
  end

  private

  def set_symbol_draft
    @symbol_draft = SymbolDraft.find(params[:id])
  end

  def symbol_draft_params
    params.require(:symbol_draft).permit(:array, :label, :transaction, :publish, :convert, :code, :offset)
  end
end
