defmodule Mudverse.Repo.Migrations.CreateRoomsDescriptions do
  use Ecto.Migration

  def change do
    create table(:rooms_descriptions) do
      add :room_id, references(:rooms, on_delete: :nothing)
      add :description_id, references(:contents, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:rooms_descriptions, [:room_id])
    create index(:rooms_descriptions, [:description_id], unique: true)
  end
end
