defmodule StreamKitWeb.StreamerAuth do
  alias StreamKit.Streamers
  import Plug.Conn
  import Phoenix.Controller

  @behaviour Plug

  def init(opts), do: opts

  def call(conn, _opts) do
    with streamer_id when not is_nil(streamer_id) <- get_session(conn, :streamer_id),
         {:ok, streamer} <- Streamers.find_by_id(streamer_id) do
      conn
      |> assign(:streamer, streamer)
      |> assign(:streamer_id, streamer_id)
    else
      _ ->
        conn
        |> redirect(to: "/")
        |> halt()
    end
  end
end
