defmodule StreamKitWeb.DashboardController do
  use StreamKitWeb, :controller

  def index(conn, _params) do
    # TODO: Assign overlays and other resources here
    conn
    |> render(:index)
  end
end
