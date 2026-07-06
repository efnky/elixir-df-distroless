defmodule App.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    port = String.to_integer(System.get_env("PORT") || "4000")

    children = [
      {Plug.Cowboy, scheme: :http, plug: App.Router, options: [port: port, ip: {0, 0, 0, 0}]}
    ]

    require Logger
    Logger.info("app listening on 0.0.0.0:#{port}")

    Supervisor.start_link(children, strategy: :one_for_one, name: App.Supervisor)
  end
end
