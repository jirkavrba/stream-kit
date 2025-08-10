defmodule StreamKit.Streamers do
  alias StreamKit.Streamer
  alias StreamKit.Repo

  @spec find_by_id(binary()) :: {:ok, Streamer.t()} | {:error, term()}
  def find_by_id(id) do
    case Repo.get(Streamer, id) do
      %Streamer{} = streamer -> {:ok, streamer}
      _ -> {:error, "Streamer with this ID was not found."}
    end
  end

  @spec from_twitch_auth(Ueberauth.Auth.t()) :: {:ok, Streamer.t()} | {:error, term()}
  def from_twitch_auth(%Ueberauth.Auth{provider: :twitch} = auth) do
    base =
      case Repo.get_by(Streamer, twitch_id: auth.uid) do
        %Streamer{} = streamer -> streamer
        _ -> %Streamer{twitch_id: auth.uid}
      end

    attrs = %{
      channel_name: auth.info.name,
      channel_image_url: auth.info.image,
      refresh_token: auth.credentials.refresh_token,
      access_token: auth.credentials.token,
      access_token_expiration: DateTime.from_unix!(auth.credentials.expires_at)
    }

    base
    |> Streamer.changeset(attrs)
    |> Repo.insert_or_update()
  end
end
