defmodule StreamKitWeb.AuthController do
  use StreamKitWeb, :controller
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
    dbg(auth)

    conn
    |> clear_session()
    |> put_session(:user_id, "1234")
    |> redirect(to: ~p"/dashboard")
  end
end
