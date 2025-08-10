defmodule StreamKit.Repo.Migrations.CreateStreamers do
  use Ecto.Migration

  def change do
    create table(:streamers, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :twitch_id, :string, unique: true
      add :channel_name, :string
      add :channel_image_url, :string
      add :refresh_token, :string
      add :access_token, :string
      add :access_token_expiration, :utc_datetime

      timestamps(type: :utc_datetime)
    end

    create unique_index(:streamers, :twitch_id)
  end
end
