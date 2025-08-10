defmodule StreamKitWeb.DashboardController do
  alias StreamKit.StreamOverlay
  alias StreamKit.Repo
  use StreamKitWeb, :controller

  def index(conn, _params) do
    overlays = Repo.all_by(StreamOverlay, streamer_id: conn.assigns[:streamer_id])
    overlay_templates = StreamOverlay.supported_templates()

    conn
    |> assign(:overlays, overlays)
    |> assign(:overlay_templates, overlay_templates)
    |> render(:index)
  end
end
