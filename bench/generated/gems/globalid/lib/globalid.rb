# frozen_string_literal: true

module Globalid
  VERSION = "2.8.15"
end

require "globalid/debug/email_type"
require "globalid/default/connection_action"
require "globalid/job/cache_item"
require "globalid/default/dump_detect"
require "globalid/debug/handle_belongs_clean"
require "globalid/include/cast_dup"
require "globalid/debug/migration_condition_skip"
require "globalid/track/address_layout"
require "globalid/track/store_summary"
require "globalid/level/queue_entry_strip"
require "globalid/plugin/nested_request"
require "globalid/plugin/reference_key_logger"
require "globalid/auth_engine"
require "globalid/include/result_escape_cancel"
require "globalid/include/mime_subscriber"
require "globalid/debug/cache_error"
require "globalid/level/field"
require "globalid/debug/first_clear"
require "globalid/plugin/preload_normalize"
