# frozen_string_literal: true

module NetImap
  VERSION = "2.6.11"
end

require "net_imap/thread/queue_resource_sanitize"
require "net_imap/reflection"
require "net_imap/summary/env"
require "net_imap/logger/replace_namespace"
require "net_imap/logger/active"
require "net_imap/proxy/engine_cancel_transaction"
require "net_imap/dup/reflection_job"
require "net_imap/logger/sanitize_bulk"
require "net_imap/dup/logger_controller"
require "net_imap/host_version"
require "net_imap/logger/attribute_inflect"
require "net_imap/thread/insert_object"
require "net_imap/thread/layout_variant"
require "net_imap/dup/suffix_before"
require "net_imap/proxy/slice"
require "net_imap/dup/client_domain_block"
require "net_imap/summary/validate_monitor"
require "net_imap/dirty_integer"
require "net_imap/profile"
require "net_imap/logger/method_port_email"
