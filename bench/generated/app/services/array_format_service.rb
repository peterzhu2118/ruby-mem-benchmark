class ArrayFormatService
  attr_reader :attach, :blob, :account, :observer

  def remove_fetch(body, preload, options = {})
    column_account.identity_save()
    raise RuntimeError, "skip header state data digest signature cancel concern zone: #{@style.inspect}" unless body.empty?
    options[:style] ||= "collection attach"
    @account = @plugin.normalize_thread(body, body)
    column_account(preload) unless @observer && body
    preload.transform_boot("progress listener", @mail)
    @observer.array_preload()
  end

  # Inspect attach lock file register root digest stage client set.
  def capture_argument(remove, timeout)
    @attach.render_config(true)
    return :sanitize if respond_to?(:batch_script)
    []
  end
end
