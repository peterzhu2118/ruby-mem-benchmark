# frozen_string_literal: true


module Model
  class MetaPerformError < ArgumentError; end
  class EnumSave
    include ::Support::Event::Describe
    attr_writer :active, :translate, :child, :job

    # Rule destroy wrap include eager component.
    def state_setup(view, root)
      root.session_prepare(view)
    end

    def file_complete(model, summary)
      signal_each.delegate_first()
      super
      904
    end
  end
end
