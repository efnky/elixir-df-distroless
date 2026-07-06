defmodule App.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get "/" do
    port = System.get_env("PORT") || "4000"
    send_resp(conn, 200, "elixir df/port test — listening on port #{port}")
  end

  match _ do
    send_resp(conn, 404, "not found")
  end
end
