defmodule StreamKit.StreamOverlay do
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id

  schema "stream_overlays" do
    field :title, :string
    field :url_token, :string
    field :template, :string
    field :template_configuration, :string

    belongs_to :streamer, StreamKit.Streamer

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(stream_overlay, attrs) do
    stream_overlay
    |> cast(attrs, [:title, :template, :template_configuration, :url_token, :streamer_id])
    |> validate_required([:title, :template, :template_configuration, :url_token, :streamer_id])
  end

  def supported_templates,
    do: [
      :mrspears445
    ]
end
