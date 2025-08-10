defmodule StreamKitWeb.PageController do
  use StreamKitWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
