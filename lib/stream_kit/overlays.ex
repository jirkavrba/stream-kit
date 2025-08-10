defmodule StreamKit.Overlays do
  alias StreamKit.Repo
  alias StreamKit.Streamer
  alias StreamKit.StreamOverlay

  @spec find(binary()) :: {:ok, StreamOverlay.t()} | {:error, term()}
  def find(url_token) do
    with overlay when not is_nil(overlay) <- Repo.get_by(StreamOverlay, url_token: url_token) do
      {:ok, Repo.preload(overlay, :streamer)}
    end
  end

  @spec create(Streamer.t(), binary()) :: {:ok, StreamOverlay.t()} | {:error, term()}
  def create(streamer, template) do
    default_title = "Overlay"
    default_configuration = Jason.encode!(%{})

    attrs = %{
      title: default_title,
      template: template,
      template_configuration: default_configuration,
      url_token: generate_overlay_token(),
      streamer_id: streamer.id
    }

    %StreamOverlay{}
    |> StreamOverlay.changeset(attrs)
    |> Repo.insert()
  end

  defp generate_overlay_token() do
    :rand.bytes(32)
    |> Base.encode16(case: :lower)
  end
end
