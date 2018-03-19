defmodule Mudverse.Repo.Migrations.CreateRoomsDescriptions do
  use Ecto.Migration

  def change do
    create table(:rooms_descriptions, primary_key: false) do
      add :room_id, references(:rooms, on_delete: :delete_all)
      add :description_id, references(:contents, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:rooms_descriptions, [:room_id])
    create index(:rooms_descriptions, [:description_id], unique: true)
  end
end
