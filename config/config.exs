# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :nav_buddy2_demo,
  generators: [timestamp_type: :utc_datetime]

# NavBuddy2: the demo resolves permissions with a custom resolver. The icon
# renderer is optional (icons are plain "hero-..." class names).
config :nav_buddy2,
  permission_resolver: NavBuddy2Demo.NavPermissions

# Configures the endpoint
config :nav_buddy2_demo, NavBuddy2DemoWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: NavBuddy2DemoWeb.ErrorHTML, json: NavBuddy2DemoWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: NavBuddy2Demo.PubSub,
  live_view: [signing_salt: "0HklyGhl"]

# Configure LiveView
config :phoenix_live_view,
  # the attribute set on all root tags. Used for Phoenix.LiveView.ColocatedCSS.
  root_tag_attribute: "phx-r",
  # The demo has no colocated assets that import from node_modules, so the
  # Windows symlink warning does not apply.
  colocated_assets: [disable_symlink_warning: true]

# Where esbuild and tailwind look up bare imports such as `import "nav_buddy2"`.
node_path = [
  Path.expand("../deps", __DIR__),
  Mix.Project.build_path(),
  # Lets 'import "nav_buddy2"' and '@import "nav_buddy2"' resolve the sibling
  # ../nav_buddy2 checkout used as a path dependency; not needed with the Hex package.
  Path.expand("../..", __DIR__)
]

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.25.4",
  nav_buddy2_demo: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => node_path}
  ]

# Configure tailwind (the version is required)
config :tailwind,
  version: "4.3.0",
  nav_buddy2_demo: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__),
    env: %{"NODE_PATH" => node_path}
  ]

# Configures Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
