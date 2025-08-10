defmodule StreamKitWeb.AuthController do
  use StreamKitWeb, :controller
  alias StreamKit.Streamers
  alias Plug.Conn
  require Logger

  plug Ueberauth

  def login(conn, _params) do
    redirect(conn, to: ~p"/auth/twitch")
  end

  def callback(
        %Conn{assigns: %{ueberauth_failure: %Ueberauth.Failure{} = failure}} = conn,
        _params
      ) do
    Logger.error(failure)

    conn
    |> put_flash(:error, "There was an error when signing in with Twitch")
    |> redirect(to: ~p"/")
  end

  def callback(%Conn{assigns: %{ueberauth_auth: %Ueberauth.Auth{} = auth}} = conn, _params) do
    with {:ok, streamer} <- Streamers.from_twitch_auth(auth) do
      conn
      |> clear_session()
      |> put_session(:streamer_id, streamer.id)
      |> redirect(to: ~p"/app/dashboard")
    else
      {:error, reason} ->
        Logger.error("Error creating streamer from Twitch auth: #{reason}")

        conn
        |> put_flash(:error, "There was an error when signing in with Twitch")
        |> redirect(to: ~p"/")
    end
  end
end
