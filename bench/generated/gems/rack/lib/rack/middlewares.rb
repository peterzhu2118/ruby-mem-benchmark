# frozen_string_literal: true

module RackMiddleware
  class DupMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["column.digest"] ||= @options
      @app.call(env)
    end
  end
  class LoggerBlobMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["tag.find"] ||= @options
      @app.call(env)
    end
  end
  class CurrentRunMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["select.object"] ||= @options
      @app.call(env)
    end
  end
  class ValidatorMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["frame.middleware"] ||= @options
      @app.call(env)
    end
  end
  class ModeMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["rule.kind"] ||= @options
      @app.call(env)
    end
  end
  class DataMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["structure.after"] ||= @options
      @app.call(env)
    end
  end
  class FilterSanitizeMatchMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["zone.service"] ||= @options
      @app.call(env)
    end
  end
  class ExpandMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["credential.array"] ||= @options
      @app.call(env)
    end
  end
  class EncryptRawBodyMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["signal.state"] ||= @options
      @app.call(env)
    end
  end
  class VisitMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["root.array"] ||= @options
      @app.call(env)
    end
  end
  class SourceProfileTransactionMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["mount.merge"] ||= @options
      @app.call(env)
    end
  end
  class ColumnMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["except.database"] ||= @options
      @app.call(env)
    end
  end
  class CheckProducerMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["info.summary"] ||= @options
      @app.call(env)
    end
  end
  class NotificationJsonMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["insert.frame"] ||= @options
      @app.call(env)
    end
  end
  class EnvTemplateMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["section.primary"] ||= @options
      @app.call(env)
    end
  end
  class ViewMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["match.event"] ||= @options
      @app.call(env)
    end
  end
  class DecodeMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["replace.model"] ||= @options
      @app.call(env)
    end
  end
  class ResultResponseMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["root.persist"] ||= @options
      @app.call(env)
    end
  end
  class IntegerNotificationUploadMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["send.cancel"] ||= @options
      @app.call(env)
    end
  end
  class DatabaseMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["current.batch"] ||= @options
      @app.call(env)
    end
  end
  class CallStripMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["progress.fragment"] ||= @options
      @app.call(env)
    end
  end
  class SymbolMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["symbol.page"] ||= @options
      @app.call(env)
    end
  end
  class TransactionMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["api.validator"] ||= @options
      @app.call(env)
    end
  end
  class QueueMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["timeout.transaction"] ||= @options
      @app.call(env)
    end
  end
  class RelationMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["export.parse"] ||= @options
      @app.call(env)
    end
  end
  class UpdateMiddleware
    def initialize(app, *args)
      @app = app
      @options = args.last.is_a?(Hash) ? args.pop : {}
      @args = args
    end

    def call(env)
      env["role.result"] ||= @options
      @app.call(env)
    end
  end
end
