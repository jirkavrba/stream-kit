defmodule StreamKit.Streamer do
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, :binary_id, autogenerate: true}

  @foreign_key_type :binary_id

  schema "streamers" do
    field :twitch_id, :string
    field :channel_name, :string
    field :channel_image_url, :string
    field :refresh_token, :string
    field :access_token, :string
    field :access_token_expiration, :utc_datetime

    has_many :overlays, StreamKit.StreamOverlay

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(streamer, attrs) do
    streamer
    |> cast(attrs, [
      :twitch_id,
      :channel_name,
      :channel_image_url,
      :refresh_token,
      :access_token,
      :access_token_expiration
    ])
    |> validate_required([
      :twitch_id,
      :channel_name,
      :channel_image_url,
      :refresh_token,
      :access_token,
      :access_token_expiration
    ])
  end
end
