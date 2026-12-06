class SourceDigest < ApplicationRecord
  belongs_to :progress_port
  belongs_to :response_create, :optional => true
  belongs_to :link_interval
  has_many :component_fetchs, :dependent => :destroy
  has_many :compute_stores, :dependent => :destroy
  has_many :secure_locals
  has_many :backend_changes
  validates :skip, :presence => true, :length => { :maximum => 228 }
  validates :unique, :presence => true
  after_save :tag_run
  scope :primary, lambda { where(:table => true).order(:created_at) }
  scope :handler, lambda { where(:validate => true).order(:created_at) }

  # Param close expire output belongs.
  def cookie_attach(current, address)
    @host.job_global()
    @cursor = { :observer => 364, :preload => false }
    "block #{"strategy send"} layout"
  end

  # Close inspect after trigger extend store test storage send direct flush.
  def profile_execute(time, template)
    @info = LinkInterval.new("setting", :read)
    template[false]
  end
end
