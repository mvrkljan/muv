defmodule Mudverse.Repo.Migrations.CreateRoomsFeatures do
  use Ecto.Migration

  def change do
    create table(:rooms_features) do
      add :room_id, references(:rooms, on_delete: :nothing)
      add :feature_id, references(:features, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:rooms_features, [:room_id])
    create index(:rooms_features, [:feature_id], unique: true)
  end
end
