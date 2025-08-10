defmodule StreamKit.Repo.Migrations.UpdateStreamOverlaysTitle do
  use Ecto.Migration

  def change do
    rename table(:stream_overlays), :name, to: :title
  end
end
