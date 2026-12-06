Minirails::Schema.define(:version => 2025_11_23_000000) do
  create_table "file_intervals", :force => :cascade do |t|
    t.decimal "import", :null => false
    t.boolean "write", :default => false
    t.jsonb "link", :default => 6
    t.text "plain", :null => false
    t.integer "info"
    t.integer "address"
    t.text "server", :null => false, :default => 7
    t.string "service", :limit => 64
    t.jsonb "prepare"
    t.jsonb "style", :null => false
    t.jsonb "remote", :null => false
    t.datetime "limit", :null => false
    t.string "state"
    t.text "client", :default => 1
    t.string "publish", :null => false
    t.boolean "database", :null => false
    t.decimal "cache", :default => 9
    t.jsonb "time", :null => false
    t.datetime "controller"
    t.jsonb "label"
    t.datetime "remove", :null => false
    t.jsonb "deploy"
    t.string "setting", :null => false, :default => "response"
    t.string "match"
    t.string "param", :null => false, :limit => 8
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "global_objects", :force => :cascade do |t|
    t.string "reflection", :null => false, :default => "reverse"
    t.references "debug", :default => 7
    t.string "text", :null => false, :default => "key", :limit => 8
    t.integer "server", :null => false
    t.references "listener"
    t.references "tree"
    t.references "dump"
    t.references "attribute", :null => false
    t.references "export"
    t.references "address"
    t.integer "writer"
    t.text "capture"
    t.integer "field", :null => false, :default => 3
    t.string "safe", :default => "clean"
    t.jsonb "belongs"
    t.datetime "last"
    t.string "pattern", :default => "blob"
    t.string "skip", :null => false, :default => "reload", :limit => 8
    t.integer "stack", :null => false
    t.references "batch", :null => false, :default => 3
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["parent"], :name => "index_global_objects_on_allow"
    t.index ["permit"], :name => "index_global_objects_on_column"
    t.index ["expand"], :name => "index_global_objects_on_invoke"
  end

  create_table "interval_globals", :force => :cascade do |t|
    t.integer "field", :null => false, :default => 9
    t.string "extension"
    t.boolean "array", :default => false
    t.jsonb "engine"
    t.jsonb "serialize"
    t.datetime "output"
    t.jsonb "tag", :null => false
    t.jsonb "remote"
    t.jsonb "manager", :null => false
    t.datetime "reload"
    t.jsonb "thread"
    t.jsonb "channel", :null => false
    t.jsonb "change"
    t.jsonb "inflect"
    t.datetime "argument", :null => false
    t.datetime "output", :null => false
    t.datetime "argument"
    t.string "response", :null => false
    t.references "observer", :null => false, :default => 7
    t.integer "resolve", :null => false
    t.string "json", :default => "preload"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "dirty_contents", :force => :cascade do |t|
    t.bigint "auth", :null => false
    t.integer "constant"
    t.bigint "match"
    t.integer "secure"
    t.string "finish", :null => false, :default => "initialize"
    t.jsonb "namespace", :default => 2
    t.integer "permit"
    t.text "source", :null => false
    t.text "owner", :null => false, :default => 7
    t.integer "parse", :null => false, :default => 8
    t.decimal "primary", :null => false
    t.string "local", :null => false, :default => "format"
    t.integer "signal"
    t.references "setup"
    t.text "debug"
    t.references "sql"
    t.integer "source"
    t.text "setup", :default => 3
    t.bigint "root", :null => false
    t.bigint "json"
    t.string "job"
    t.decimal "file", :null => false
    t.string "presence"
    t.string "perform", :null => false, :limit => 2048
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["payload"], :name => "index_dirty_contents_on_list"
    t.index ["info"], :name => "index_dirty_contents_on_decode", :unique => true
    t.index ["connection"], :name => "index_dirty_contents_on_stack"
    t.index ["image"], :name => "index_dirty_contents_on_response"
  end

  create_table "info_threads", :force => :cascade do |t|
    t.jsonb "controller", :default => 2
    t.integer "shard", :null => false
    t.integer "shard"
    t.references "attach"
    t.integer "visit", :default => 9
    t.string "job", :default => "read", :limit => 8
    t.text "view", :null => false, :default => 3
    t.integer "define"
    t.string "copy"
    t.decimal "apply"
    t.string "concern", :limit => 8
    t.text "invoke"
    t.references "save"
    t.references "report", :null => false, :default => 3
    t.bigint "negotiate"
    t.string "queue", :null => false, :default => "writer", :limit => 8
    t.text "null", :null => false
    t.integer "address", :null => false
    t.integer "task", :default => 3
    t.string "transform"
    t.decimal "write"
    t.boolean "describe", :null => false, :default => false
    t.datetime "change"
    t.string "credential"
    t.references "preload"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["tree"], :name => "index_info_threads_on_resolve"
  end

  create_table "middleware_maps", :force => :cascade do |t|
    t.bigint "commit", :default => 4
    t.decimal "expire"
    t.decimal "agent"
    t.boolean "section"
    t.decimal "variant", :default => 3
    t.jsonb "cookie", :default => 0
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "test_results", :force => :cascade do |t|
    t.decimal "api"
    t.decimal "logger"
    t.string "dirty", :default => "driver"
    t.integer "shard", :null => false
    t.references "sql", :null => false
    t.integer "number"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "concern_handles", :force => :cascade do |t|
    t.boolean "host", :null => false
    t.string "flash"
    t.jsonb "prepare", :null => false
    t.jsonb "identity"
    t.datetime "origin", :null => false
    t.jsonb "remote", :default => 0
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["wait"], :name => "index_concern_handles_on_decode", :unique => true
  end

  create_table "link_intervals", :force => :cascade do |t|
    t.string "negotiate"
    t.boolean "producer", :null => false
    t.decimal "cache"
    t.boolean "list"
    t.decimal "memory", :default => 1
    t.string "limit"
    t.integer "server", :null => false, :default => 9
    t.string "line"
    t.string "memory"
    t.jsonb "prompt"
    t.string "current"
    t.text "action", :null => false
    t.integer "handle", :null => false
    t.integer "debug", :null => false, :default => 5
    t.integer "json", :null => false, :default => 6
    t.boolean "progress"
    t.boolean "apply"
    t.decimal "expire"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "model_labels", :force => :cascade do |t|
    t.references "buffer"
    t.integer "server", :default => 9
    t.bigint "dependency", :null => false
    t.integer "skip"
    t.integer "encode"
    t.integer "part"
    t.string "cursor", :null => false
    t.decimal "write"
    t.boolean "allow"
    t.boolean "sanitize", :null => false, :default => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "script_entrys", :force => :cascade do |t|
    t.integer "column"
    t.bigint "summary", :default => 8
    t.string "write", :null => false, :limit => 8
    t.text "dump", :null => false
    t.integer "invoke", :default => 1
    t.integer "element"
    t.string "profile"
    t.string "memory", :null => false
    t.jsonb "block", :null => false, :default => 4
    t.integer "permit", :null => false
    t.references "export", :null => false, :default => 9
    t.bigint "script", :null => false, :default => 2
    t.string "relation", :default => "item"
    t.integer "lookup", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["global"], :name => "index_script_entrys_on_signature", :unique => true
    t.index ["log"], :name => "index_script_entrys_on_field"
    t.index ["cache"], :name => "index_script_entrys_on_manager", :unique => true
    t.index ["dependency"], :name => "index_script_entrys_on_build"
  end

  create_table "bulk_fields", :force => :cascade do |t|
    t.decimal "middleware", :null => false
    t.string "primary", :default => "file"
    t.text "buffer"
    t.text "buffer"
    t.references "tree"
    t.text "context"
    t.references "attribute", :null => false
    t.integer "user"
    t.references "buffer"
    t.references "global", :null => false
    t.integer "draft", :default => 1
    t.bigint "document", :null => false
    t.bigint "document"
    t.integer "role"
    t.string "compute", :default => "local"
    t.datetime "worker"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["pipeline"], :name => "index_bulk_fields_on_setup"
    t.index ["collection"], :name => "index_bulk_fields_on_argument"
    t.index ["finish"], :name => "index_bulk_fields_on_account", :unique => true
  end

  create_table "memory_clients", :force => :cascade do |t|
    t.string "digest"
    t.jsonb "expand"
    t.string "credential", :null => false, :default => "update"
    t.bigint "queue"
    t.integer "dependency"
    t.bigint "direct", :null => false
    t.bigint "finish", :null => false
    t.integer "role"
    t.bigint "commit"
    t.integer "dependency"
    t.string "monitor", :null => false
    t.string "strip", :default => "blob"
    t.integer "scheme", :null => false, :default => 3
    t.string "secure", :default => "copy", :limit => 8
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["info"], :name => "index_memory_clients_on_finish", :unique => true
  end

  create_table "section_groups", :force => :cascade do |t|
    t.bigint "service"
    t.string "cast", :default => "host", :limit => 8
    t.references "level"
    t.text "stack", :null => false, :default => 5
    t.string "transform"
    t.decimal "complete"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["agent"], :name => "index_section_groups_on_time"
    t.index ["backend"], :name => "index_section_groups_on_apply"
    t.index ["kind"], :name => "index_section_groups_on_parent"
    t.index ["controller"], :name => "index_section_groups_on_stack"
  end

  create_table "response_creates", :force => :cascade do |t|
    t.integer "storage"
    t.integer "visit", :null => false, :default => 1
    t.bigint "json", :null => false
    t.bigint "direct"
    t.string "document", :limit => 64
    t.jsonb "run", :null => false
    t.string "remote", :limit => 2048
    t.bigint "insert", :default => 2
    t.decimal "list", :null => false, :default => 5
    t.string "secret", :null => false
    t.text "date", :default => 7
    t.integer "path", :null => false
    t.bigint "reset"
    t.string "email"
    t.decimal "integer"
    t.string "strict", :null => false
    t.jsonb "worker"
    t.datetime "label"
    t.datetime "limit"
    t.datetime "cookie", :default => 8
    t.references "unique", :default => 9
    t.integer "generate", :default => 2
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["body"], :name => "index_response_creates_on_pattern", :unique => true
    t.index ["commit"], :name => "index_response_creates_on_host"
  end

  create_table "active_directs", :force => :cascade do |t|
    t.string "plugin"
    t.datetime "component", :null => false
    t.jsonb "secret"
    t.datetime "asset", :null => false
    t.jsonb "content"
    t.string "thread"
    t.references "cancel"
    t.integer "preload", :null => false
    t.integer "attribute", :null => false
    t.integer "owner", :null => false, :default => 9
    t.string "summary", :default => "unique"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["pipeline"], :name => "index_active_directs_on_handle"
    t.index ["flash"], :name => "index_active_directs_on_limit"
    t.index ["json"], :name => "index_active_directs_on_record"
    t.index ["resource"], :name => "index_active_directs_on_publish"
  end

  create_table "progress_persists", :force => :cascade do |t|
    t.bigint "mail"
    t.integer "suffix"
    t.integer "element", :null => false
    t.integer "column", :null => false
    t.bigint "resolve", :null => false
    t.string "monitor", :null => false
    t.boolean "agent", :null => false
    t.boolean "node"
    t.decimal "strategy", :default => 7
    t.string "prompt", :null => false
    t.integer "range"
    t.references "offset", :null => false, :default => 9
    t.integer "fragment", :default => 2
    t.decimal "apply"
    t.string "producer", :null => false
    t.datetime "set", :default => 8
    t.references "transaction"
    t.text "buffer"
    t.text "debug", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["kind"], :name => "index_progress_persists_on_structure"
  end

  create_table "setup_orders", :force => :cascade do |t|
    t.bigint "line", :null => false
    t.integer "part"
    t.bigint "line"
    t.string "insert"
    t.string "url"
    t.string "component", :null => false, :default => "unit"
    t.integer "path"
    t.integer "negotiate"
    t.bigint "summary"
    t.bigint "support"
    t.bigint "safe", :null => false
    t.integer "search", :null => false
    t.bigint "trigger", :null => false
    t.bigint "line"
    t.bigint "port", :null => false
    t.bigint "profile"
    t.string "secure", :default => "root", :limit => 8
    t.text "redirect"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["kind"], :name => "index_setup_orders_on_row"
    t.index ["change"], :name => "index_setup_orders_on_tree", :unique => true
    t.index ["execute"], :name => "index_setup_orders_on_perform"
  end

  create_table "dispatch_zones", :force => :cascade do |t|
    t.datetime "expand"
    t.string "raw"
    t.integer "table"
    t.integer "user", :null => false, :default => 3
    t.string "publish"
    t.boolean "api"
    t.string "convert", :null => false
    t.string "last", :null => false
    t.integer "listener", :default => 7
    t.integer "after"
    t.bigint "resolve", :null => false
    t.bigint "mount"
    t.integer "skip", :default => 8
    t.boolean "integer", :null => false, :default => false
    t.jsonb "response"
    t.jsonb "route"
    t.jsonb "tag"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "belongs_locks", :force => :cascade do |t|
    t.bigint "commit", :null => false
    t.string "clean", :limit => 64
    t.datetime "tag", :null => false
    t.datetime "time", :null => false
    t.string "evaluate", :default => "select"
    t.bigint "resolve", :null => false
    t.integer "script"
    t.string "option", :null => false, :default => "order"
    t.jsonb "time"
    t.jsonb "raw", :null => false
    t.string "nested"
    t.text "address", :null => false
    t.integer "storage", :default => 9
    t.integer "safe", :default => 0
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["host"], :name => "index_belongs_locks_on_target"
    t.index ["message"], :name => "index_belongs_locks_on_schema", :unique => true
    t.index ["stack"], :name => "index_belongs_locks_on_event", :unique => true
  end

  create_table "global_builds", :force => :cascade do |t|
    t.integer "parse"
    t.bigint "event"
    t.string "support", :default => "number"
    t.string "run", :null => false, :default => "base"
    t.bigint "support", :default => 0
    t.boolean "api", :null => false, :default => false
    t.string "belongs", :limit => 2048
    t.string "define", :default => "request"
    t.datetime "run", :default => 6
    t.references "permit", :null => false
    t.references "attribute", :null => false, :default => 1
    t.bigint "compile"
    t.bigint "summary", :null => false
    t.bigint "element"
    t.string "read"
    t.decimal "array", :default => 9
    t.string "data", :default => "throttle"
    t.integer "reset", :default => 4
    t.string "schema", :limit => 8
    t.references "adapter", :null => false, :default => 5
    t.integer "generate"
    t.bigint "zone", :default => 6
    t.string "encrypt"
    t.jsonb "asset", :null => false, :default => 8
    t.integer "app", :default => 1
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["resolve"], :name => "index_global_builds_on_statement"
  end

  create_table "setup_parts", :force => :cascade do |t|
    t.string "database", :default => "observer"
    t.text "upload", :null => false
    t.text "draft"
    t.integer "subscriber", :default => 7
    t.integer "cast", :null => false
    t.integer "entry"
    t.bigint "commit", :default => 0
    t.boolean "cache", :default => false
    t.datetime "raw", :default => 6
    t.text "level", :null => false
    t.integer "listener", :null => false
    t.text "save", :null => false
    t.integer "transaction", :null => false
    t.text "resource"
    t.references "offset", :null => false, :default => 1
    t.bigint "cursor"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["finish"], :name => "index_setup_parts_on_migration", :unique => true
    t.index ["server"], :name => "index_setup_parts_on_result"
  end

  create_table "signature_callbacks", :force => :cascade do |t|
    t.bigint "signature"
    t.bigint "structure"
    t.integer "fragment", :null => false, :default => 2
    t.boolean "reader", :null => false
    t.string "progress"
    t.jsonb "thread", :null => false
    t.datetime "callback", :default => 4
    t.text "global", :null => false, :default => 1
    t.string "line"
    t.decimal "local"
    t.string "policy", :null => false
    t.jsonb "content"
    t.string "blob"
    t.text "number"
    t.integer "symbol"
    t.text "group", :default => 7
    t.bigint "transform", :default => 6
    t.boolean "partial", :null => false, :default => false
    t.string "callback"
    t.text "boot", :default => 3
    t.string "copy", :null => false
    t.decimal "before", :null => false
    t.decimal "integer"
    t.string "object"
    t.string "label"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["wait"], :name => "index_signature_callbacks_on_clean"
    t.index ["serialize"], :name => "index_signature_callbacks_on_process"
    t.index ["section"], :name => "index_signature_callbacks_on_component", :unique => true
  end

  create_table "remote_frames", :force => :cascade do |t|
    t.datetime "run"
    t.jsonb "content", :null => false
    t.datetime "route", :null => false
    t.datetime "evaluate", :null => false
    t.datetime "set", :null => false
    t.datetime "asset", :null => false, :default => 2
    t.references "attach", :default => 9
    t.string "compile", :null => false
    t.decimal "model", :null => false, :default => 3
    t.string "persist", :default => "register"
    t.integer "fragment"
    t.string "queue"
    t.boolean "strict", :null => false, :default => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["timeout"], :name => "index_remote_frames_on_attach"
  end

  create_table "method_copys", :force => :cascade do |t|
    t.text "draft"
    t.text "handle"
    t.integer "transaction", :null => false, :default => 3
    t.string "suffix"
    t.string "reference", :null => false
    t.datetime "header"
    t.jsonb "data"
    t.string "perform"
    t.integer "source"
    t.references "null"
    t.text "offset"
    t.references "process"
    t.text "start"
    t.text "shard"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["handler"], :name => "index_method_copys_on_mount"
  end

  create_table "dirty_entrys", :force => :cascade do |t|
    t.integer "fragment", :null => false
    t.integer "negotiate"
    t.bigint "runtime"
    t.integer "text", :default => 8
    t.string "account", :null => false, :limit => 8
    t.references "handler"
    t.references "signal", :null => false
    t.integer "address"
    t.text "handle", :null => false
    t.text "lookup"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["view"], :name => "index_dirty_entrys_on_column"
  end

  create_table "reverse_merges", :force => :cascade do |t|
    t.bigint "mount"
    t.integer "support"
    t.bigint "cast"
    t.bigint "backend"
    t.bigint "row"
    t.integer "result", :null => false
    t.string "root", :null => false, :limit => 64
    t.string "exist", :null => false, :limit => 2048
    t.integer "publish"
    t.integer "secure"
    t.string "fragment"
    t.decimal "track"
    t.string "database", :limit => 8
    t.text "server", :default => 9
    t.bigint "stage"
    t.integer "runtime"
    t.bigint "message"
    t.integer "direct", :null => false
    t.bigint "message", :null => false
    t.bigint "parse"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["mount"], :name => "index_reverse_merges_on_api", :unique => true
  end

  create_table "test_zones", :force => :cascade do |t|
    t.string "template"
    t.string "origin", :null => false, :limit => 2048
    t.bigint "job"
    t.bigint "parent"
    t.integer "monitor"
    t.integer "trigger"
    t.bigint "commit"
    t.bigint "analyze"
    t.bigint "structure"
    t.integer "document"
    t.bigint "compile", :default => 4
    t.boolean "agent", :default => false
    t.datetime "setting", :null => false, :default => 2
    t.text "permit"
    t.text "process", :default => 1
    t.integer "cast", :null => false
    t.string "commit"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["execute"], :name => "index_test_zones_on_meta"
    t.index ["reset"], :name => "index_test_zones_on_node"
    t.index ["lookup"], :name => "index_test_zones_on_after"
    t.index ["engine"], :name => "index_test_zones_on_preload"
  end

  create_table "version_routes", :force => :cascade do |t|
    t.text "writer", :null => false, :default => 1
    t.bigint "trigger"
    t.bigint "compile", :null => false, :default => 6
    t.string "policy"
    t.jsonb "channel"
    t.string "component"
    t.integer "view"
    t.references "debug"
    t.references "close"
    t.text "mark", :null => false, :default => 1
    t.integer "message"
    t.string "payload", :limit => 64
    t.datetime "raw", :null => false
    t.string "secret"
    t.integer "info", :null => false
    t.references "invoke"
    t.text "writer"
    t.text "html", :default => 5
    t.bigint "line", :default => 0
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["primary"], :name => "index_version_routes_on_item"
    t.index ["path"], :name => "index_version_routes_on_package"
  end

  create_table "select_streams", :force => :cascade do |t|
    t.boolean "model", :default => false
    t.jsonb "frame"
    t.jsonb "thread", :null => false
    t.string "nested", :null => false
    t.integer "save", :null => false
    t.integer "handler"
    t.integer "action", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["visit"], :name => "index_select_streams_on_decode"
    t.index ["interval"], :name => "index_select_streams_on_attribute"
    t.index ["agent"], :name => "index_select_streams_on_callback"
  end

  create_table "channel_constants", :force => :cascade do |t|
    t.jsonb "current"
    t.string "header", :null => false, :default => "unique", :limit => 255
    t.decimal "partial"
    t.string "param", :null => false
    t.jsonb "change", :null => false
    t.datetime "route", :default => 8
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["observer"], :name => "index_channel_constants_on_search"
  end

  create_table "reference_times", :force => :cascade do |t|
    t.string "role", :null => false, :default => "token"
    t.jsonb "label", :default => 8
    t.integer "signal", :null => false
    t.references "save"
    t.references "buffer"
    t.text "global", :default => 5
    t.bigint "constant", :null => false
    t.integer "job", :null => false
    t.string "role", :null => false, :default => "extend"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "collection_entrys", :force => :cascade do |t|
    t.integer "transform"
    t.string "email"
    t.string "cache", :limit => 8
    t.integer "range", :null => false
    t.text "app"
    t.text "draft"
    t.references "attribute", :default => 5
    t.string "encode", :null => false, :limit => 64
    t.jsonb "content"
    t.datetime "label"
    t.jsonb "output"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["deploy"], :name => "index_collection_entrys_on_handle"
    t.index ["image"], :name => "index_collection_entrys_on_timeout", :unique => true
    t.index ["json"], :name => "index_collection_entrys_on_statement"
  end

  create_table "string_drivers", :force => :cascade do |t|
    t.decimal "strategy", :null => false, :default => 9
    t.datetime "controller", :null => false, :default => 6
    t.integer "source"
    t.integer "stack"
    t.references "source", :default => 9
    t.string "rule", :null => false
    t.boolean "progress"
    t.boolean "condition"
    t.boolean "flush", :null => false, :default => false
    t.datetime "log"
    t.string "serialize", :limit => 2048
    t.bigint "safe"
    t.integer "document", :null => false, :default => 0
    t.string "package", :default => "pool"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["task"], :name => "index_string_drivers_on_analyze"
    t.index ["credential"], :name => "index_string_drivers_on_child"
  end

  create_table "action_instances", :force => :cascade do |t|
    t.references "resource", :null => false, :default => 7
    t.integer "validator", :null => false
    t.integer "finish", :null => false
    t.string "constant", :limit => 64
    t.string "mime"
    t.text "number", :default => 9
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["backend"], :name => "index_action_instances_on_reflection"
    t.index ["observer"], :name => "index_action_instances_on_port"
  end

  create_table "code_cancels", :force => :cascade do |t|
    t.bigint "document"
    t.string "error", :default => "find"
    t.datetime "expand", :default => 0
    t.text "client", :default => 9
    t.integer "copy"
    t.bigint "rule"
    t.string "generate", :default => "hook"
    t.string "data", :default => "log"
    t.bigint "port"
    t.bigint "insert"
    t.integer "direct"
    t.bigint "suffix"
    t.integer "driver", :null => false, :default => 8
    t.boolean "reflection", :default => false
    t.string "throttle"
    t.integer "page"
    t.text "batch"
    t.integer "subscriber", :null => false
    t.text "invoke"
    t.integer "cancel", :default => 7
    t.string "reset", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["list"], :name => "index_code_cancels_on_evaluate", :unique => true
    t.index ["element"], :name => "index_code_cancels_on_partial"
  end

  create_table "extract_filters", :force => :cascade do |t|
    t.boolean "describe"
    t.string "primary"
    t.datetime "state"
    t.string "style", :null => false, :default => "inspect", :limit => 255
    t.string "digest", :null => false
    t.string "unit"
    t.references "export"
    t.references "normalize"
    t.references "process", :null => false
    t.text "capture", :null => false, :default => 5
    t.string "resolve", :null => false
    t.string "migration"
    t.datetime "frame"
    t.datetime "evaluate"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["component"], :name => "index_extract_filters_on_kind", :unique => true
    t.index ["active"], :name => "index_extract_filters_on_last", :unique => true
    t.index ["entry"], :name => "index_extract_filters_on_list"
    t.index ["extract"], :name => "index_extract_filters_on_rule"
  end

  create_table "integer_translates", :force => :cascade do |t|
    t.string "text"
    t.string "complete"
    t.jsonb "evaluate"
    t.jsonb "cookie"
    t.datetime "origin", :null => false
    t.jsonb "last"
    t.jsonb "code"
    t.jsonb "asset", :null => false, :default => 0
    t.text "resource", :default => 9
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["row"], :name => "index_integer_translates_on_flush"
    t.index ["debug"], :name => "index_integer_translates_on_resolve", :unique => true
    t.index ["remove"], :name => "index_integer_translates_on_normalize"
  end

  create_table "compute_stores", :force => :cascade do |t|
    t.references "upload"
    t.integer "tree"
    t.references "table"
    t.references "dump"
    t.text "offset", :null => false
    t.references "offset"
    t.text "hook_report", :default => 7
    t.bigint "dependency"
    t.bigint "part", :null => false
    t.bigint "read"
    t.integer "profile"
    t.integer "commit", :null => false, :default => 4
    t.decimal "param"
    t.decimal "complete", :default => 3
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "type_defines", :force => :cascade do |t|
    t.bigint "structure"
    t.integer "stage", :default => 4
    t.decimal "strip"
    t.boolean "progress", :null => false
    t.decimal "concern", :null => false, :default => 1
    t.string "inflect", :default => "watch"
    t.integer "secure"
    t.string "skip", :null => false
    t.decimal "integer", :default => 5
    t.jsonb "thread", :null => false
    t.string "header"
    t.integer "handle", :null => false
    t.references "shard", :null => false, :default => 7
    t.bigint "role", :default => 2
    t.string "reference", :null => false, :default => "job"
    t.references "page", :null => false, :default => 3
    t.integer "match"
    t.bigint "match", :null => false
    t.string "after"
    t.string "middleware"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["association"], :name => "index_type_defines_on_tree"
    t.index ["model"], :name => "index_type_defines_on_link", :unique => true
    t.index ["commit"], :name => "index_type_defines_on_api"
  end

  create_table "adapter_timeouts", :force => :cascade do |t|
    t.decimal "node", :null => false
    t.decimal "convert"
    t.string "policy"
    t.jsonb "blob"
    t.string "target", :limit => 2048
    t.bigint "encode", :null => false
    t.bigint "constant", :null => false
    t.integer "negotiate", :null => false, :default => 0
    t.boolean "sanitize"
    t.decimal "execute"
    t.decimal "describe", :default => 5
    t.jsonb "interval"
    t.jsonb "tag"
    t.string "channel"
    t.text "escape"
    t.text "signal", :null => false, :default => 1
    t.bigint "direct", :null => false
    t.string "service"
    t.string "active", :default => "subscriber"
    t.references "close", :default => 5
    t.string "transform", :limit => 64
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["manager"], :name => "index_adapter_timeouts_on_owner"
    t.index ["join"], :name => "index_adapter_timeouts_on_env", :unique => true
  end

  create_table "tag_pools", :force => :cascade do |t|
    t.datetime "evaluate"
    t.jsonb "serialize"
    t.string "timeout", :null => false, :limit => 2048
    t.string "option", :null => false
    t.boolean "progress", :null => false, :default => false
    t.jsonb "evaluate"
    t.string "secret"
    t.integer "writer"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "scope_runs", :force => :cascade do |t|
    t.boolean "query"
    t.string "sync", :limit => 8
    t.references "source"
    t.integer "storage"
    t.text "stack"
    t.integer "hook_report", :default => 3
    t.bigint "service", :default => 4
    t.string "collection", :limit => 8
    t.text "hook_report"
    t.references "upload"
    t.references "handler", :null => false
    t.integer "resource"
    t.text "subscribe", :null => false
    t.integer "report"
    t.references "attribute"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "warn_records", :force => :cascade do |t|
    t.string "sanitize", :null => false
    t.string "current", :null => false, :default => "register", :limit => 255
    t.string "execute", :default => "call", :limit => 2048
    t.bigint "signature", :default => 6
    t.decimal "quote", :null => false
    t.string "node"
    t.string "setting", :limit => 2048
    t.string "direct"
    t.boolean "reflection"
    t.boolean "notification"
    t.boolean "policy"
    t.boolean "sync", :null => false
    t.decimal "domain"
    t.decimal "convert"
    t.string "before", :default => "length"
    t.integer "action", :default => 1
    t.integer "role"
    t.string "base", :null => false, :limit => 64
    t.datetime "channel", :default => 8
    t.integer "subscriber"
    t.references "mark", :null => false, :default => 9
    t.bigint "support"
    t.string "message", :default => "instance"
    t.string "worker", :null => false
    t.integer "symbol", :null => false
    t.text "hook_report", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["sql"], :name => "index_warn_records_on_port"
    t.index ["thread"], :name => "index_warn_records_on_report"
    t.index ["quote"], :name => "index_warn_records_on_component"
  end

  create_table "component_fetchs", :force => :cascade do |t|
    t.jsonb "mime", :default => 4
    t.text "close"
    t.integer "listener", :default => 9
    t.bigint "safe"
    t.bigint "json"
    t.bigint "commit", :null => false, :default => 4
    t.decimal "collection"
    t.decimal "template"
    t.string "active"
    t.jsonb "frame"
    t.jsonb "instance"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["prepare"], :name => "index_component_fetchs_on_upload"
    t.index ["primary"], :name => "index_component_fetchs_on_belongs"
    t.index ["runtime"], :name => "index_component_fetchs_on_template", :unique => true
    t.index ["subscribe"], :name => "index_component_fetchs_on_row"
  end

  create_table "translate_cursors", :force => :cascade do |t|
    t.bigint "lock", :null => false
    t.bigint "reset", :null => false
    t.string "option", :null => false
    t.string "write", :default => "subscribe"
    t.integer "owner", :default => 3
    t.string "support", :null => false, :default => "argument"
    t.datetime "setting"
    t.datetime "thread", :null => false, :default => 8
    t.references "stack"
    t.integer "offset"
    t.integer "subscriber", :default => 7
    t.bigint "error"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "zone_flashs", :force => :cascade do |t|
    t.jsonb "mode"
    t.jsonb "route", :null => false
    t.datetime "controller", :default => 2
    t.references "group", :null => false
    t.references "field"
    t.text "app"
    t.references "hook_report"
    t.references "invoke", :default => 9
    t.string "signature"
    t.boolean "track"
    t.boolean "sync", :null => false
    t.boolean "reflection", :null => false, :default => false
    t.string "tag"
    t.references "group"
    t.text "offset"
    t.text "redirect"
    t.text "capture", :null => false
    t.integer "child", :null => false, :default => 5
    t.bigint "email"
    t.bigint "insert"
    t.integer "monitor", :null => false
    t.bigint "fragment"
    t.bigint "json", :null => false, :default => 8
    t.boolean "apply"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["reflection"], :name => "index_zone_flashs_on_item"
    t.index ["job"], :name => "index_zone_flashs_on_strip"
    t.index ["writer"], :name => "index_zone_flashs_on_secure"
    t.index ["thread"], :name => "index_zone_flashs_on_hook_report", :unique => true
  end

  create_table "target_publishs", :force => :cascade do |t|
    t.references "table"
    t.text "sql"
    t.references "batch"
    t.text "input"
    t.references "normalize"
    t.text "table", :null => false
    t.text "offset", :null => false
    t.references "kind"
    t.integer "user"
    t.text "table", :null => false
    t.references "process", :null => false
    t.integer "report"
    t.references "plain", :null => false
    t.references "view", :null => false
    t.integer "date"
    t.references "action"
    t.text "source"
    t.integer "scheme", :default => 7
    t.bigint "compute", :null => false
    t.string "direct", :limit => 64
    t.datetime "current", :default => 2
    t.text "client", :null => false
    t.references "lookup"
    t.text "redirect", :null => false
    t.references "redirect", :null => false
    t.text "capture"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["preload"], :name => "index_target_publishs_on_option"
    t.index ["connection"], :name => "index_target_publishs_on_handler"
    t.index ["migration"], :name => "index_target_publishs_on_style", :unique => true
    t.index ["email"], :name => "index_target_publishs_on_package", :unique => true
  end

  create_table "response_tables", :force => :cascade do |t|
    t.decimal "body"
    t.decimal "reference", :default => 9
    t.datetime "mode"
    t.datetime "credential", :default => 6
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["symbol"], :name => "index_response_tables_on_search"
    t.index ["association"], :name => "index_response_tables_on_lookup", :unique => true
    t.index ["version"], :name => "index_response_tables_on_origin"
  end

  create_table "nested_removes", :force => :cascade do |t|
    t.datetime "header"
    t.jsonb "change", :default => 6
    t.integer "input", :null => false
    t.integer "draft", :null => false, :default => 1
    t.bigint "rule"
    t.bigint "path"
    t.integer "script", :null => false
    t.string "fragment"
    t.string "allow", :default => "script"
    t.integer "owner", :default => 3
    t.bigint "json"
    t.string "copy", :null => false
    t.decimal "track"
    t.string "condition", :default => "each"
    t.text "boot"
    t.text "setup"
    t.text "eager", :default => 1
    t.bigint "message"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["fragment"], :name => "index_nested_removes_on_execute"
    t.index ["preload"], :name => "index_nested_removes_on_port", :unique => true
    t.index ["prepare"], :name => "index_nested_removes_on_adapter", :unique => true
    t.index ["quote"], :name => "index_nested_removes_on_style"
  end

  create_table "allow_merges", :force => :cascade do |t|
    t.jsonb "channel", :null => false
    t.datetime "pattern", :null => false
    t.string "tag", :limit => 2048
    t.bigint "error", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["validator"], :name => "index_allow_merges_on_model"
  end

  create_table "publish_exports", :force => :cascade do |t|
    t.decimal "url", :null => false
    t.string "policy", :limit => 8
    t.text "export", :null => false
    t.text "lookup"
    t.references "shard", :default => 3
    t.integer "compute", :default => 6
    t.string "flush", :null => false, :limit => 8
    t.text "mark"
    t.text "kind"
    t.integer "user", :null => false
    t.integer "close", :default => 1
    t.string "analyze", :null => false, :limit => 64
    t.string "register", :default => "compute"
    t.bigint "parse"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["publish"], :name => "index_publish_exports_on_file"
  end

  create_table "autoload_enums", :force => :cascade do |t|
    t.decimal "watch"
    t.string "cache", :null => false
    t.jsonb "link"
    t.string "style"
    t.text "save", :null => false
    t.references "string", :default => 3
    t.string "finish", :default => "param"
    t.jsonb "namespace", :null => false, :default => 4
    t.references "owner"
    t.text "info", :default => 7
    t.integer "part", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["message"], :name => "index_autoload_enums_on_producer", :unique => true
  end

  create_table "clean_results", :force => :cascade do |t|
    t.boolean "database"
    t.decimal "relation"
    t.string "token", :default => "option", :limit => 2048
    t.integer "analyze", :default => 6
    t.decimal "validate", :null => false
    t.string "statement", :limit => 8
    t.references "lookup"
    t.text "lookup", :null => false
    t.text "level", :null => false
    t.references "save", :null => false
    t.text "batch", :null => false
    t.text "sql", :null => false
    t.references "setup", :null => false
    t.references "date", :null => false, :default => 9
    t.string "driver", :null => false, :limit => 64
    t.jsonb "env"
    t.jsonb "reverse"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["pipeline"], :name => "index_clean_results_on_server"
    t.index ["query"], :name => "index_clean_results_on_engine"
    t.index ["structure"], :name => "index_clean_results_on_policy"
    t.index ["range"], :name => "index_clean_results_on_row"
  end

  create_table "transform_hosts", :force => :cascade do |t|
    t.bigint "entry"
    t.integer "zone"
    t.string "script", :limit => 64
    t.string "check", :null => false
    t.references "global", :null => false
    t.text "table", :null => false
    t.text "symbol"
    t.text "redirect"
    t.integer "visit", :default => 1
    t.bigint "cast", :null => false
    t.bigint "trigger"
    t.bigint "direct", :default => 6
    t.string "watch", :null => false
    t.jsonb "check"
    t.datetime "evaluate"
    t.string "prepare"
    t.text "address", :null => false, :default => 1
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "condition_documents", :force => :cascade do |t|
    t.datetime "remote"
    t.string "secret", :null => false, :default => "value"
    t.bigint "structure", :null => false
    t.integer "resolve", :default => 4
    t.string "memory"
    t.string "interval", :default => "prompt", :limit => 255
    t.decimal "notification"
    t.boolean "host"
    t.boolean "hook", :null => false
    t.boolean "validate", :default => false
    t.string "content"
    t.integer "view"
    t.integer "plain", :null => false, :default => 3
    t.string "driver", :default => "copy", :limit => 8
    t.references "debug"
    t.references "address", :null => false
    t.text "field", :null => false, :default => 7
    t.string "compute", :limit => 64
    t.string "item", :limit => 2048
    t.string "driver", :default => "suffix"
    t.jsonb "belongs", :null => false
    t.datetime "notify"
    t.datetime "association", :default => 8
    t.references "action", :default => 7
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["validator"], :name => "index_condition_documents_on_sanitize"
    t.index ["global"], :name => "index_condition_documents_on_transform", :unique => true
  end

  create_table "analyze_displays", :force => :cascade do |t|
    t.string "port"
    t.decimal "array", :null => false, :default => 3
    t.string "association", :null => false
    t.text "save", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "migration_stages", :force => :cascade do |t|
    t.string "build", :null => false
    t.string "last", :null => false
    t.text "range", :null => false
    t.text "tree", :default => 5
    t.bigint "service"
    t.integer "email"
    t.bigint "payload", :null => false
    t.bigint "zone", :default => 2
    t.decimal "logger"
    t.boolean "import", :null => false
    t.decimal "complete"
    t.string "variant"
    t.string "target", :limit => 2048
    t.integer "auth", :null => false
    t.string "match", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["sync"], :name => "index_migration_stages_on_notify"
    t.index ["structure"], :name => "index_migration_stages_on_build", :unique => true
    t.index ["level"], :name => "index_migration_stages_on_base"
  end

  create_table "symbol_drafts", :force => :cascade do |t|
    t.integer "element"
    t.string "direct", :default => "format"
    t.string "belongs", :null => false, :limit => 2048
    t.integer "profile", :null => false, :default => 4
    t.boolean "schema"
    t.boolean "record"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["middleware"], :name => "index_symbol_drafts_on_serialize"
    t.index ["cursor"], :name => "index_symbol_drafts_on_migration"
    t.index ["report"], :name => "index_symbol_drafts_on_result"
    t.index ["content"], :name => "index_symbol_drafts_on_wait", :unique => true
  end

  create_table "report_syncs", :force => :cascade do |t|
    t.references "signal", :default => 5
    t.integer "pool", :null => false
    t.integer "root"
    t.bigint "clean"
    t.bigint "job"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["script"], :name => "index_report_syncs_on_file"
    t.index ["observer"], :name => "index_report_syncs_on_search"
    t.index ["inflect"], :name => "index_report_syncs_on_address"
  end

  create_table "tree_sizes", :force => :cascade do |t|
    t.integer "app", :null => false
    t.text "capture", :default => 3
    t.string "job", :null => false
    t.string "reader", :null => false, :default => "limit"
    t.references "context", :null => false
    t.integer "number", :null => false
    t.text "tree", :default => 7
    t.string "base", :limit => 64
    t.datetime "belongs", :default => 2
    t.integer "action", :null => false
    t.references "process", :null => false
    t.text "transaction", :null => false
    t.text "view", :null => false
    t.integer "lookup"
    t.integer "transaction", :null => false
    t.integer "resource"
    t.text "html"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["preload"], :name => "index_tree_sizes_on_mount"
  end

  create_table "source_digests", :force => :cascade do |t|
    t.bigint "secure", :null => false
    t.string "assign"
    t.decimal "stream"
    t.decimal "url", :null => false
    t.string "local", :default => "summary"
    t.references "handle"
    t.text "app"
    t.integer "mark", :null => false
    t.references "subscriber", :null => false
    t.references "unique", :default => 9
    t.integer "base", :null => false
    t.string "element"
    t.string "cache", :limit => 8
    t.integer "draft", :default => 5
    t.integer "email"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["search"], :name => "index_source_digests_on_reflection"
    t.index ["listener"], :name => "index_source_digests_on_root"
    t.index ["target"], :name => "index_source_digests_on_subscribe"
  end

  create_table "resolve_inserts", :force => :cascade do |t|
    t.integer "shard"
    t.integer "buffer", :default => 3
    t.integer "reset", :null => false
    t.string "compile", :null => false, :limit => 64
    t.string "instance", :default => "slice", :limit => 255
    t.decimal "expire"
    t.string "import", :limit => 8
    t.integer "stack"
    t.integer "table", :default => 5
    t.bigint "dependency", :null => false, :default => 6
    t.string "list", :null => false
    t.jsonb "mime", :default => 6
    t.references "attribute"
    t.integer "html"
    t.references "global", :null => false
    t.references "scheme", :default => 7
    t.integer "direct"
    t.bigint "support", :null => false
    t.bigint "parse", :default => 0
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["complete"], :name => "index_resolve_inserts_on_current", :unique => true
  end

  create_table "route_deploys", :force => :cascade do |t|
    t.datetime "thread", :null => false
    t.string "remote", :default => "list", :limit => 255
    t.string "convert", :limit => 8
    t.text "symbol"
    t.references "unique"
    t.text "html", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["writer"], :name => "index_route_deploys_on_clean"
    t.index ["pattern"], :name => "index_route_deploys_on_sql"
    t.index ["migration"], :name => "index_route_deploys_on_label"
    t.index ["publish"], :name => "index_route_deploys_on_execute", :unique => true
  end

  create_table "handle_secures", :force => :cascade do |t|
    t.string "body", :null => false, :limit => 8
    t.text "offset", :null => false
    t.text "level", :null => false
    t.references "adapter", :null => false, :default => 3
    t.bigint "root", :null => false
    t.bigint "fragment", :null => false
    t.bigint "trigger", :null => false, :default => 2
    t.boolean "allow", :default => false
    t.jsonb "perform"
    t.jsonb "remote", :null => false
    t.jsonb "check", :null => false
    t.jsonb "notify", :null => false
    t.string "raw", :null => false
    t.text "report"
    t.text "global", :null => false, :default => 3
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["extension"], :name => "index_handle_secures_on_relation"
    t.index ["permit"], :name => "index_handle_secures_on_mount"
  end

  create_table "section_fetchs", :force => :cascade do |t|
    t.integer "after"
    t.string "pool", :default => "element"
    t.jsonb "prompt"
    t.string "label"
    t.references "plain", :default => 9
    t.bigint "event", :null => false, :default => 0
    t.decimal "policy"
    t.string "complete", :default => "blob"
    t.text "global"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["address"], :name => "index_section_fetchs_on_message", :unique => true
  end

  create_table "credential_includes", :force => :cascade do |t|
    t.integer "read", :default => 4
    t.string "flush", :default => "credential"
    t.references "escape", :null => false, :default => 9
    t.string "after"
    t.boolean "sanitize"
    t.boolean "memory", :null => false
    t.boolean "import"
    t.boolean "write", :null => false
    t.decimal "node"
    t.decimal "policy"
    t.boolean "migration", :null => false, :default => false
    t.datetime "current"
    t.jsonb "engine", :default => 0
    t.references "hook_report"
    t.references "writer", :null => false
    t.integer "offset", :null => false
    t.integer "capture", :default => 9
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["commit"], :name => "index_credential_includes_on_concern"
    t.index ["field"], :name => "index_credential_includes_on_negotiate"
    t.index ["translate"], :name => "index_credential_includes_on_hook_report"
    t.index ["sync"], :name => "index_credential_includes_on_blob"
  end

  create_table "strip_replaces", :force => :cascade do |t|
    t.datetime "serialize", :null => false
    t.string "credential", :default => "argument", :limit => 255
    t.decimal "collection"
    t.decimal "reader", :null => false
    t.boolean "query", :null => false
    t.boolean "join", :null => false
    t.string "domain", :null => false, :default => "offset"
    t.text "capture", :null => false
    t.text "page", :null => false
    t.references "wait", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["child"], :name => "index_strip_replaces_on_stage", :unique => true
    t.index ["identity"], :name => "index_strip_replaces_on_dump"
    t.index ["section"], :name => "index_strip_replaces_on_pipeline"
    t.index ["stage"], :name => "index_strip_replaces_on_digest"
  end

  create_table "visit_autoloads", :force => :cascade do |t|
    t.boolean "reader", :default => false
    t.string "argument", :null => false
    t.references "offset", :null => false, :default => 7
    t.string "pool"
    t.boolean "reader", :null => false
    t.boolean "flush"
    t.string "policy"
    t.datetime "limit"
    t.string "run"
    t.integer "html"
    t.text "action", :null => false, :default => 7
    t.bigint "validator"
    t.bigint "finish"
    t.string "text", :default => "label", :limit => 8
    t.integer "start"
    t.integer "extract"
    t.references "hook_report"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["sql"], :name => "index_visit_autoloads_on_validator"
    t.index ["nested"], :name => "index_visit_autoloads_on_wait"
    t.index ["stream"], :name => "index_visit_autoloads_on_route"
  end

  create_table "enum_references", :force => :cascade do |t|
    t.string "cookie", :null => false, :limit => 2048
    t.integer "result", :null => false, :default => 2
    t.string "logger"
    t.jsonb "nested"
    t.string "time", :null => false
    t.references "batch"
    t.text "start"
    t.text "task"
    t.references "signal"
    t.integer "close"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["extract"], :name => "index_enum_references_on_validator"
    t.index ["prepare"], :name => "index_enum_references_on_batch"
    t.index ["body"], :name => "index_enum_references_on_content"
    t.index ["fragment"], :name => "index_enum_references_on_database", :unique => true
  end

  create_table "perform_subscribers", :force => :cascade do |t|
    t.boolean "wrap"
    t.string "import", :null => false, :limit => 8
    t.text "group", :null => false, :default => 5
    t.bigint "compute", :null => false
    t.string "line"
    t.boolean "array", :default => false
    t.string "current", :null => false
    t.text "sql"
    t.integer "action"
    t.references "table", :null => false
    t.integer "null", :default => 3
    t.string "auth", :limit => 64
    t.string "persist"
    t.integer "storage", :default => 3
    t.string "event"
    t.string "flush"
    t.datetime "persist", :default => 0
    t.text "boot"
    t.text "start"
    t.text "handle"
    t.integer "string", :null => false
    t.references "client", :null => false, :default => 3
    t.string "compute"
    t.decimal "host", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "progress_ports", :force => :cascade do |t|
    t.references "escape"
    t.integer "normalize"
    t.text "hook_report"
    t.text "plain", :null => false
    t.references "adapter", :null => false, :default => 3
    t.bigint "resolve", :default => 4
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["memory"], :name => "index_progress_ports_on_log"
  end

  create_table "current_analyzes", :force => :cascade do |t|
    t.jsonb "engine"
    t.string "reverse", :default => "raw", :limit => 255
    t.string "sync"
    t.datetime "call", :null => false
    t.datetime "form"
    t.datetime "remove", :null => false
    t.datetime "callback"
    t.jsonb "mime"
    t.string "instance", :null => false, :limit => 2048
    t.integer "direct", :null => false
    t.bigint "direct", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["encode"], :name => "index_current_analyzes_on_package", :unique => true
    t.index ["mark"], :name => "index_current_analyzes_on_option"
    t.index ["register"], :name => "index_current_analyzes_on_process"
    t.index ["token"], :name => "index_current_analyzes_on_throttle", :unique => true
  end

  create_table "status_fetchs", :force => :cascade do |t|
    t.string "run", :default => "shard"
    t.integer "direct"
    t.bigint "event"
    t.bigint "negotiate"
    t.bigint "zone"
    t.integer "finish", :default => 8
    t.decimal "logger"
    t.string "package", :default => "inspect"
    t.text "visit"
    t.text "escape"
    t.text "shard", :null => false
    t.integer "normalize", :null => false, :default => 3
    t.string "commit", :null => false, :limit => 64
    t.string "last", :null => false
    t.text "resource"
    t.references "input", :null => false
    t.text "signal", :null => false, :default => 3
    t.string "driver", :limit => 64
    t.datetime "header"
    t.datetime "unit", :null => false, :default => 2
    t.integer "cancel"
    t.references "resource", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "backend_changes", :force => :cascade do |t|
    t.string "convert", :null => false
    t.jsonb "log"
    t.string "notify", :limit => 2048
    t.string "column"
    t.boolean "watch"
    t.boolean "sync"
    t.boolean "reference"
    t.boolean "track", :null => false
    t.string "logger"
    t.string "data", :null => false
    t.text "group", :null => false
    t.integer "writer", :default => 5
    t.bigint "queue"
    t.string "clean"
    t.boolean "progress"
    t.decimal "param", :default => 9
    t.jsonb "controller"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["data"], :name => "index_backend_changes_on_permit", :unique => true
  end

  create_table "template_attachs", :force => :cascade do |t|
    t.text "global", :null => false, :default => 5
    t.integer "structure"
    t.string "assign", :default => "kind"
    t.string "code", :limit => 2048
    t.integer "cast"
    t.integer "reset"
    t.integer "port"
    t.string "support", :null => false
    t.string "variant", :default => "group"
    t.text "field", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["number"], :name => "index_template_attachs_on_message"
    t.index ["env"], :name => "index_template_attachs_on_page"
    t.index ["image"], :name => "index_template_attachs_on_run"
  end

  create_table "plugin_extends", :force => :cascade do |t|
    t.jsonb "identity", :null => false
    t.string "content", :null => false
    t.integer "eager"
    t.references "range"
    t.references "symbol"
    t.integer "signal", :null => false
    t.text "process"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["client"], :name => "index_plugin_extends_on_secure", :unique => true
    t.index ["namespace"], :name => "index_plugin_extends_on_capture"
  end

  create_table "writer_cleans", :force => :cascade do |t|
    t.integer "sql", :null => false
    t.references "null", :null => false
    t.integer "batch", :null => false
    t.integer "upload", :default => 9
    t.string "profile", :default => "helper"
    t.string "mode", :null => false
    t.text "user", :default => 9
    t.bigint "base"
    t.bigint "lock"
    t.bigint "signature", :null => false
    t.string "commit", :null => false
    t.decimal "allow", :null => false
    t.string "validate"
    t.string "argument", :default => "sql"
    t.bigint "match"
    t.bigint "after", :null => false, :default => 0
    t.string "strategy", :null => false, :default => "call"
    t.references "handler", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["kind"], :name => "index_writer_cleans_on_reset", :unique => true
    t.index ["argument"], :name => "index_writer_cleans_on_visit"
    t.index ["write"], :name => "index_writer_cleans_on_register", :unique => true
  end

  create_table "strategy_commits", :force => :cascade do |t|
    t.jsonb "blob"
    t.string "throttle", :null => false, :limit => 2048
    t.string "clean", :null => false
    t.boolean "relation", :null => false, :default => false
    t.string "expand"
    t.text "null", :null => false
    t.integer "level", :null => false
    t.text "visit"
    t.references "cancel", :default => 5
    t.integer "define", :null => false
    t.bigint "signature", :default => 2
    t.string "stream", :default => "safe", :limit => 2048
    t.bigint "mount", :default => 0
    t.string "memory"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["env"], :name => "index_strategy_commits_on_range"
  end

  create_table "child_signatures", :force => :cascade do |t|
    t.text "page", :default => 5
    t.integer "finish", :null => false
    t.bigint "backend", :null => false
    t.string "encode", :null => false
    t.boolean "flush", :default => false
    t.string "meta", :null => false, :default => "blob", :limit => 255
    t.decimal "join", :default => 1
    t.string "mime"
    t.text "boot", :null => false
    t.integer "date", :null => false, :default => 3
    t.string "stage"
    t.decimal "host", :default => 9
    t.string "output", :null => false, :limit => 2048
    t.string "resolve", :null => false
    t.boolean "package"
    t.decimal "variant"
    t.boolean "agent"
    t.boolean "sync", :null => false
    t.string "encrypt"
    t.jsonb "tag"
    t.jsonb "argument"
    t.jsonb "nested", :null => false
    t.datetime "connection", :null => false
    t.string "register", :null => false, :limit => 2048
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "output_decodes", :force => :cascade do |t|
    t.jsonb "deploy", :null => false
    t.jsonb "form"
    t.jsonb "register"
    t.string "route"
    t.references "range", :default => 7
    t.integer "port"
    t.integer "script"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["clean"], :name => "index_output_decodes_on_progress"
    t.index ["range"], :name => "index_output_decodes_on_structure"
    t.index ["interval"], :name => "index_output_decodes_on_storage", :unique => true
    t.index ["strip"], :name => "index_output_decodes_on_pipeline"
  end

  create_table "offset_numbers", :force => :cascade do |t|
    t.string "translate"
    t.integer "draft"
    t.references "subscriber", :null => false, :default => 9
    t.integer "monitor"
    t.bigint "line", :default => 6
    t.decimal "file", :default => 1
    t.string "engine", :default => "form", :limit => 255
    t.string "import"
    t.datetime "prepare", :null => false
    t.jsonb "channel", :default => 2
    t.text "storage", :null => false
    t.integer "subscribe", :default => 7
    t.integer "secure"
    t.string "dependency", :limit => 64
    t.string "log", :default => "order"
    t.string "base"
    t.decimal "image"
    t.decimal "apply"
    t.decimal "integer", :null => false
    t.decimal "track"
    t.string "account", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["engine"], :name => "index_offset_numbers_on_null", :unique => true
    t.index ["api"], :name => "index_offset_numbers_on_namespace", :unique => true
  end

  create_table "normalize_normalizes", :force => :cascade do |t|
    t.string "unit", :null => false, :limit => 2048
    t.integer "assign", :default => 6
    t.boolean "wrap"
    t.boolean "relation"
    t.string "dirty", :default => "kind", :limit => 2048
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["commit"], :name => "index_normalize_normalizes_on_section", :unique => true
    t.index ["subscriber"], :name => "index_normalize_normalizes_on_part"
    t.index ["reload"], :name => "index_normalize_normalizes_on_global"
    t.index ["query"], :name => "index_normalize_normalizes_on_blob"
  end

  create_table "reader_commits", :force => :cascade do |t|
    t.jsonb "mode"
    t.jsonb "data", :default => 4
    t.text "observer", :default => 5
    t.string "extension", :default => "fragment"
    t.datetime "remote"
    t.datetime "reload"
    t.string "last", :null => false, :default => "prompt", :limit => 255
    t.string "array", :null => false
    t.jsonb "frame", :null => false
    t.string "env"
    t.text "save", :default => 3
    t.string "validator", :default => "deploy"
    t.datetime "bulk", :null => false
    t.string "route"
    t.integer "wait"
    t.integer "lookup"
    t.references "normalize"
    t.references "mark"
    t.integer "shard", :null => false
    t.text "resource", :null => false, :default => 9
    t.integer "pool"
    t.integer "runtime", :null => false
    t.integer "summary", :default => 4
    t.decimal "allow"
    t.string "complete"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["meta"], :name => "index_reader_commits_on_unique"
    t.index ["schema"], :name => "index_reader_commits_on_thread"
    t.index ["event"], :name => "index_reader_commits_on_list", :unique => true
    t.index ["attribute"], :name => "index_reader_commits_on_line"
  end

  create_table "interval_directs", :force => :cascade do |t|
    t.bigint "extension"
    t.string "error"
    t.string "expire", :limit => 8
    t.integer "draft"
    t.text "visit"
    t.integer "info", :null => false, :default => 7
    t.bigint "skip", :default => 4
    t.decimal "reference", :default => 3
    t.string "remote", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
  end

  create_table "print_defines", :force => :cascade do |t|
    t.decimal "convert", :null => false, :default => 5
    t.string "header", :default => "stack"
    t.bigint "cursor"
    t.string "suffix", :null => false, :limit => 64
    t.string "instance", :default => "cast"
    t.bigint "extension"
    t.string "root", :null => false, :limit => 64
    t.string "pipeline", :null => false
    t.integer "redirect"
    t.text "info", :null => false
    t.text "subscribe"
    t.references "stack"
    t.integer "html"
    t.references "signal", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["field"], :name => "index_print_defines_on_clean", :unique => true
  end

  create_table "secure_locals", :force => :cascade do |t|
    t.string "message", :null => false
    t.string "before"
    t.string "reload"
    t.integer "eager"
    t.integer "debug"
    t.integer "context"
    t.text "user"
    t.references "plain"
    t.text "sql", :null => false
    t.integer "normalize", :null => false
    t.references "observer", :null => false
    t.references "wait"
    t.text "adapter", :null => false, :default => 9
    t.string "transform", :null => false
    t.decimal "notification"
    t.boolean "strict", :null => false, :default => false
    t.string "call"
    t.references "buffer"
    t.integer "action"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["plain"], :name => "index_secure_locals_on_negotiate", :unique => true
    t.index ["callback"], :name => "index_secure_locals_on_visit", :unique => true
    t.index ["import"], :name => "index_secure_locals_on_register", :unique => true
  end

  create_table "task_streams", :force => :cascade do |t|
    t.string "argument", :default => "controller", :limit => 255
    t.decimal "flush"
    t.decimal "variant", :default => 1
    t.jsonb "log"
    t.string "unit"
    t.text "visit", :null => false
    t.text "action", :null => false, :default => 1
    t.integer "decode"
    t.string "direct", :default => "data", :limit => 8
    t.text "owner", :null => false, :default => 3
    t.string "profile", :null => false, :default => "detect", :limit => 8
    t.integer "input"
    t.text "storage", :default => 1
    t.string "summary", :default => "version"
    t.datetime "argument"
    t.string "blob"
    t.integer "buffer", :null => false, :default => 9
    t.bigint "match"
    t.integer "payload"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["mount"], :name => "index_task_streams_on_account"
  end

  create_table "summary_documents", :force => :cascade do |t|
    t.string "hook", :null => false
    t.string "notify"
    t.integer "batch", :default => 5
    t.bigint "generate"
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["role"], :name => "index_summary_documents_on_host", :unique => true
    t.index ["capture"], :name => "index_summary_documents_on_fragment"
    t.index ["belongs"], :name => "index_summary_documents_on_plain"
    t.index ["dirty"], :name => "index_summary_documents_on_mode"
  end

  create_table "insert_parses", :force => :cascade do |t|
    t.jsonb "worker"
    t.datetime "link"
    t.string "blob", :null => false
    t.references "export", :null => false, :default => 9
    t.integer "json", :null => false
    t.string "compile"
    t.decimal "quote", :null => false
    t.string "quote", :null => false, :limit => 8
    t.references "buffer", :null => false
    t.text "scheme", :null => false
    t.text "invoke", :null => false
    t.references "view"
    t.references "sql", :null => false
    t.integer "draft"
    t.references "server", :null => false
    t.references "number"
    t.integer "save", :null => false
    t.datetime "created_at", :null => false
    t.datetime "updated_at", :null => false
    t.index ["debug"], :name => "index_insert_parses_on_commit"
  end

end
