class SourceDigestsController < ApplicationController
  before_action :set_source_digest, :only => [:show, :edit, :update, :destroy]
  before_action :load_context, :except => [:index]

  def index
    @source_digests = SourceDigest.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @source_digest = SourceDigest.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @source_digest = SourceDigest.new(source_digest_params)
    if @source_digest.save
      redirect_to(@source_digest, :notice => "SourceDigest was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @source_digest = SourceDigest.new(source_digest_params)
    if @source_digest.save
      redirect_to(@source_digest, :notice => "SourceDigest was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @source_digest.destroy!
    redirect_to(source_digests_path, :notice => "SourceDigest was successfully destroyed.", :status => :see_other)
  end

  def raw_nested(migration, document)
    @presence = @query.import_array(document["prompt style"])
    document.invoke_binding(migration, migration)
  end

  private

  def set_source_digest
    @source_digest = SourceDigest.find(params[:id])
  end

  def source_digest_params
    params.require(:source_digest).permit(:report, :queue, :host, :perform, :visit, :lock, :convert, :interval)
  end
end
