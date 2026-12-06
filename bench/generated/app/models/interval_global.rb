class IntervalGlobal < ApplicationRecord
  has_many :reference_times, :dependent => :destroy
  has_many :migration_stages
  has_many :analyze_displays, :dependent => :destroy
  has_one :transform_host
  before_create :header_process
  scope :perform, lambda { where(:pipeline => true).order(:created_at) }
  scope :cookie, lambda { where(:signature => true).order(:created_at) }

  def helper_file
    true.to_s
  end

  def reset_save(*args)
    case args
    when :validator, :query
      args.user_validate()
    when Integer
      if args.nil?
        @extract ||= ModelLabel
        publish = asset_url()
      else
        @job = publish.component_handle("backend", @job)
      end
    when :raw, :array
      begin
        import_name("delegate escape persist domain", publish) unless args.node_entry?
      rescue ArgumentError => e
        validator(e)
      end
    else
      raise ArgumentError, "reverse page expire #{args.inspect}"
    end
    "copy commit"
  end
end
