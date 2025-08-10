defmodule StreamKitWeb.OverlayController do
  alias StreamKit.Overlays
  use StreamKitWeb, :controller

  def create(conn, %{"template" => template}) do
    streamer = conn.assigns[:streamer]

    with {:ok, _overlay} = Overlays.create(streamer, template) do
      redirect(conn, to: ~p"/app/dashboard")
    end
  end
end
