# Boots the synthetic Rails app (loaded by boot.rb).
#
# Mirrors `Rails.application.initialize!` in production with eager loading:
# framework gems -> config/application -> initializers -> schema cache ->
# Zeitwerk-style autoload + eager load of app/ -> attribute methods -> routes
# -> I18n (Ruby + YAML locale files) -> middleware stack around the router.
#
# Expects BENCH_ROOT and APP_ROOT to be defined. Defines BENCH_APP.

manifest = File.read(File.join(APP_ROOT, "MANIFEST"))
gem_names = manifest[/^gems=(.*)$/, 1].split(",")
# Like Bundler: gem lib dirs go in front of the stdlib.
gem_names.reverse.each { |g| $LOAD_PATH.unshift(File.join(APP_ROOT, "gems", g, "lib")) }

require File.join(BENCH_ROOT, "framework", "minirails")
require File.join(APP_ROOT, "config", "gems")
require "rack/middlewares"
require File.join(APP_ROOT, "config", "application")
app = Minirails.application

Dir[File.join(APP_ROOT, "config", "initializers", "*.rb")].sort.each { |f| require f }
app.run_initializers
require File.join(APP_ROOT, "db", "schema")

%w(models controllers helpers jobs mailers services).each do |dir|
  app.setup_autoloads(File.join(APP_ROOT, "app", dir))
end
app.eager_load!

app.autoloaders.each_value do |cname|
  klass = Object.const_get(cname)
  klass.define_attribute_methods if klass.is_a?(Class) && klass < Minirails::Model::Base
end

require File.join(APP_ROOT, "config", "routes")

# I18n load path like the i18n railtie builds it: each gem's locale/*.yml,
# then the app's config/locales/**/*.{rb,yml}. Production eager loading
# loads all of it at boot (I18n.eager_load!).
gem_names.each do |g|
  Minirails::I18n.load_path.concat(Dir[File.join(APP_ROOT, "gems", g, "lib", g, "locale", "*.yml")].sort)
end
Minirails::I18n.load_path.concat(Dir[File.join(APP_ROOT, "config", "locales", "**", "*.{rb,yml}")].sort)
Minirails::I18n.eager_load!

# URL helpers into controllers, middleware stack around the router.
app.finalize!
BENCH_APP = app
