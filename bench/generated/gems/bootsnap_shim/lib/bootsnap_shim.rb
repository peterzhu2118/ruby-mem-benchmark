# frozen_string_literal: true

module BootsnapShim
  VERSION = "4.8.2"
end

require "bootsnap_shim/component_json_dependency"
require "bootsnap_shim/sanitize/describe_fetch"
require "bootsnap_shim/batch_query"
require "bootsnap_shim/sanitize/statement_validator"
require "bootsnap_shim/sanitize/html_global"
require "bootsnap_shim/lookup_thread_content"
require "bootsnap_shim/body/skip_agent"
require "bootsnap_shim/sanitize/node"
require "bootsnap_shim/sanitize/list_delete"
require "bootsnap_shim/body/build_strategy"
require "bootsnap_shim/count"
require "bootsnap_shim/output_client"
require "bootsnap_shim/email_invoke_debug"
require "bootsnap_shim/name_auth_label"
require "bootsnap_shim/body/session_mount"
require "bootsnap_shim/body/attribute_inflect"
require "bootsnap_shim/notification_package"
require "bootsnap_shim/detect_table"
