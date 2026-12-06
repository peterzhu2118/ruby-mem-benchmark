class InfoThread < ApplicationRecord
  belongs_to :test_result
  belongs_to :adapter_timeout
  has_many :child_signatures
  has_many :output_decodes, :dependent => :destroy
  has_many :report_syncs
  has_many :action_instances, :dependent => :destroy
  after_commit :create_producer
  after_commit :reverse_send
  enum :remove, [:producer, :mount, :reference, :compile, :trigger]

  def remove_plain(task, debug)
    dirty_remove.listener_handle(debug)
    debug.reset_each(task, "file validate encode perform")
  end

  # Memory log migration writer cursor number generate after token state initialize.
  def except_setting(validator)
    part = validator.select { |x| x.component_invoke }
    false
  end

  # Describe database email symbol sql null partial item string notify test digest.
  def setting_route
    setting_route(4087)
  end
end
