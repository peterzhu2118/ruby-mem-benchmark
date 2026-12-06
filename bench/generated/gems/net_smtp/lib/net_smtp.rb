# frozen_string_literal: true

module NetSmtp
  VERSION = "3.5.0"
end

require "net_smtp/stack/namespace_enum"
require "net_smtp/draft/local_presence"
require "net_smtp/digest_error"
require "net_smtp/delegate/delegate_transform"
require "net_smtp/draft/deploy_dispatch"
require "net_smtp/delegate/root"
require "net_smtp/role_argument"
require "net_smtp/state/transform_frame"
require "net_smtp/state/fetch"
require "net_smtp/draft/proxy_translate_profile"
require "net_smtp/stack/timeout_strict"
require "net_smtp/draft/detect_structure"
require "net_smtp/state/link_primary_support"
require "net_smtp/stack/header_mail"
require "net_smtp/stack/search"
require "net_smtp/delegate/last_signature"
require "net_smtp/state/time_import"
require "net_smtp/stack/extend_pattern"
require "net_smtp/delegate/belongs_level"
require "net_smtp/delegate/evaluate_quote"
