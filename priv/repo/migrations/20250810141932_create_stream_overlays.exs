defmodule StreamKit.Repo.Migrations.CreateStreamOverlays do
  use Ecto.Migration

  def change do
    create table(:stream_overlays, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :name, :string, null: false
      add :url_token, :string, null: false
      add :streamer_id, references(:streamers, on_delete: :delete_all, type: :binary_id)
      add :template, :string
      add :template_configuration, :text

      timestamps(type: :utc_datetime)
    end

    create index(:stream_overlays, [:streamer_id])
    create unique_index(:stream_overlays, [:url_token])
  end
end
