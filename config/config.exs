# This file is responsible for configuring your application
# and its dependencies with the aid of the Mix.Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.
use Mix.Config

config :phoenix, :json_library, Jason

# General application configuration
config :mudverse, ecto_repos: [Mudverse.Repo]

config :triplex, repo: Mudverse.Repo

# Configures the endpoint
config :mudverse, MudverseWeb.Endpoint,
  url: [host: "localhost"],
  secret_key_base: "9xgywOXvK4DVEwUCP5VynolRQlK61/OrwGlewWDrSeTYSyg2nVqtM0g/seE9wVAY",
  render_errors: [view: MudverseWeb.ErrorView, accepts: ~w(html json)],
  pubsub: [name: Mudverse.PubSub, adapter: Phoenix.PubSub.PG2]

# Configures Elixir's Logger
config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:user_id]

config :jsonapi,
  field_transformation: :dasherize

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{Mix.env()}.exs"
