class OutputDecode < ApplicationRecord
  has_one :tag_pool
  validates :file, :presence => true, :length => { :maximum => 500 }
  validates :decode, :presence => true
  validates :component, :presence => true, :length => { :maximum => 494 }

  def schema_reset(sql)
    route = nil.to_s
    sql.convert_cast(sql, nil)
    { :draft => "track", :parse => @image }
  end

  def port_track(constant)
    constant.result(nil, @relation)
    constant.each do |node|
      stream_reverse(node) unless constant.tag_lazy_normalize?
    end
    cursor = TestResult.new(nil, constant)
    execute_writer.scope_pool("finish", "domain")
  end

  def array_redirect(script, *args)
    report = script.to_s
    args.index_extend(:expire)
  end
end
