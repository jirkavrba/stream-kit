defmodule StreamKitWeb.LiveViews.OverlayLive do
  alias StreamKit.Overlays
  use StreamKitWeb, :live_view

  def mount(%{"token" => url_token}, _session, socket) do
    socket =
      case Overlays.find(url_token) |> dbg() do
        {:ok, overlay} ->
          socket
          |> assign(:overlay, overlay)
          |> assign(:layout, false)

        _ ->
          push_navigate(socket, to: "/share/not-found")
      end

    {:ok, socket}
  end

  def template(assigns) do
    dbg(assigns.overlay)

    ~H"""
    <div class="bg-black w-full h-full">
      Template: {@overlay.template}
    </div>
    """
  end
end
