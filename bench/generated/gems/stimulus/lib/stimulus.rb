# frozen_string_literal: true

module Stimulus
  VERSION = "2.8.1"
end

require "stimulus/component/relation_map"
require "stimulus/body/session_normalize"
require "stimulus/range/search_sync"
require "stimulus/flash/remote"
require "stimulus/log_map"
require "stimulus/count/nested_pool"
require "stimulus/range/script_current"
require "stimulus/body/lock_render"
require "stimulus/adapter_concern"
require "stimulus/body/write_runtime_child"
require "stimulus/body/check_origin"
require "stimulus/body/flush_skip"
require "stimulus/flash/pipeline_service"
require "stimulus/flash/reflection_subscriber_eager"
require "stimulus/range/belongs_reload_check"
require "stimulus/component/skip_session"
