Minirails.application.routes.draw do
  root "file_intervals#index"
  resources :file_intervals, :only => [:index, :show]
  resources :global_objects
  get "/global_objects/:id/app", :to => "global_objects#send", :as => "reader_global_object"
  resources :interval_globals do
    resources :dirty_contents, :only => [:index, :create]
  end
  get "/interval_globals/:id/insert", :to => "interval_globals#frame", :as => "account_interval_global"
  resources :dirty_contents
  get "/dirty_contents/:id/dump", :to => "dirty_contents#dump", :as => "symbol_dirty_content"
  namespace :admin do
    resources :info_threads, :only => [:index, :show, :update]
  end
  resources :info_threads, :only => [:index, :show]
  get "/info_threads/:id/unit", :to => "info_threads#except", :as => "validate_info_thread"
  resources :middleware_maps, :only => [:index, :show]
  get "/middleware_maps/:id/report", :to => "middleware_maps#report", :as => "memory_middleware_map"
  resources :test_results
  resources :concern_handles do
    resources :link_intervals, :only => [:index, :create]
  end
  resources :link_intervals
  get "/link_intervals/:id/level", :to => "link_intervals#require", :as => "convert_link_interval"
  resources :model_labels, :only => [:index, :show]
  resources :script_entrys, :only => [:index, :show]
  resources :bulk_fields, :only => [:index, :show]
  resources :memory_clients do
    resources :section_groups, :only => [:index, :create]
  end
  namespace :admin do
    resources :section_groups, :only => [:index, :show, :update]
  end
  resources :section_groups
  resources :response_creates
  get "/response_creates/:id/meta", :to => "response_creates#sanitize", :as => "source_response_create"
  resources :active_directs
  get "/active_directs/:id/attach", :to => "active_directs#api", :as => "package_active_direct"
  resources :progress_persists
  resources :setup_orders do
    resources :dispatch_zones, :only => [:index, :create]
  end
  resources :dispatch_zones, :only => [:index, :show]
  resources :belongs_locks
  get "/belongs_locks/:id/subscriber", :to => "belongs_locks#mount", :as => "assign_belongs_lock"
  resources :global_builds, :only => [:index, :show]
  get "/global_builds/:id/middleware", :to => "global_builds#plugin", :as => "test_global_build"
  resources :setup_parts
  get "/setup_parts/:id/count", :to => "setup_parts#response", :as => "column_setup_part"
  namespace :admin do
    resources :signature_callbacks, :only => [:index, :show, :update]
  end
  resources :signature_callbacks do
    resources :remote_frames, :only => [:index, :create]
  end
  get "/signature_callbacks/:id/size", :to => "signature_callbacks#before", :as => "message_signature_callback"
  resources :remote_frames
  get "/remote_frames/:id/column", :to => "remote_frames#memory", :as => "task_remote_frame"
  resources :method_copys, :only => [:index, :show]
  get "/method_copys/:id/notification", :to => "method_copys#log", :as => "redirect_method_copy"
  resources :dirty_entrys
  resources :reverse_merges
  resources :test_zones do
    resources :version_routes, :only => [:index, :create]
  end
  get "/test_zones/:id/variant", :to => "test_zones#autoload", :as => "run_test_zone"
  resources :version_routes, :only => [:index, :show]
  resources :select_streams
  resources :channel_constants
  get "/channel_constants/:id/commit", :to => "channel_constants#compute", :as => "map_channel_constant"
  namespace :admin do
    resources :reference_times, :only => [:index, :show, :update]
  end
  resources :reference_times
  resources :collection_entrys do
    resources :string_drivers, :only => [:index, :create]
  end
  get "/collection_entrys/:id/timeout", :to => "collection_entrys#thread", :as => "hook_collection_entry"
  resources :string_drivers, :only => [:index, :show]
  get "/string_drivers/:id/map", :to => "string_drivers#nested", :as => "setup_string_driver"
  resources :action_instances, :only => [:index, :show]
  get "/action_instances/:id/helper", :to => "action_instances#validator", :as => "timeout_action_instance"
  resources :code_cancels
  resources :extract_filters, :only => [:index, :show]
  resources :integer_translates do
    resources :compute_stores, :only => [:index, :create]
  end
  get "/integer_translates/:id/string", :to => "integer_translates#null", :as => "enum_integer_translate"
  resources :compute_stores
  resources :type_defines, :only => [:index, :show]
  namespace :admin do
    resources :adapter_timeouts, :only => [:index, :show, :update]
  end
  resources :adapter_timeouts, :only => [:index, :show]
  resources :tag_pools
  resources :scope_runs do
    resources :warn_records, :only => [:index, :create]
  end
  resources :warn_records, :only => [:index, :show]
  resources :component_fetchs, :only => [:index, :show]
  get "/component_fetchs/:id/owner", :to => "component_fetchs#invoke", :as => "close_component_fetch"
  resources :translate_cursors, :only => [:index, :show]
  resources :zone_flashs
  resources :target_publishs do
    resources :response_tables, :only => [:index, :create]
  end
  resources :response_tables, :only => [:index, :show]
  namespace :admin do
    resources :nested_removes, :only => [:index, :show, :update]
  end
  resources :nested_removes
  resources :allow_merges
  resources :publish_exports
  resources :autoload_enums do
    resources :clean_results, :only => [:index, :create]
  end
  get "/autoload_enums/:id/port", :to => "autoload_enums#copy", :as => "job_autoload_enum"
  resources :clean_results, :only => [:index, :show]
  resources :transform_hosts
  resources :condition_documents
  resources :analyze_displays
  resources :migration_stages do
    resources :symbol_drafts, :only => [:index, :create]
  end
  namespace :admin do
    resources :symbol_drafts, :only => [:index, :show, :update]
  end
  resources :symbol_drafts
  get "/symbol_drafts/:id/user", :to => "symbol_drafts#summary", :as => "json_symbol_draft"
  resources :report_syncs, :only => [:index, :show]
  get "/report_syncs/:id/role", :to => "report_syncs#except", :as => "collection_report_sync"
  resources :tree_sizes
  resources :source_digests, :only => [:index, :show]
  resources :resolve_inserts do
    resources :route_deploys, :only => [:index, :create]
  end
  resources :route_deploys
  resources :handle_secures
  resources :section_fetchs
  get "/section_fetchs/:id/batch", :to => "section_fetchs#param", :as => "env_section_fetch"
  resources :credential_includes, :only => [:index, :show]
  namespace :admin do
    resources :strip_replaces, :only => [:index, :show, :update]
  end
  resources :strip_replaces do
    resources :visit_autoloads, :only => [:index, :create]
  end
  get "/strip_replaces/:id/size", :to => "strip_replaces#entry", :as => "reference_strip_replace"
  resources :visit_autoloads
  get "/visit_autoloads/:id/finish", :to => "visit_autoloads#sanitize", :as => "html_visit_autoload"
  resources :enum_references
  get "/up", :to => "rails/health#show", :as => "rails_health_check"
end
