defmodule Mudverse.Repo.Migrations.CreateRoomDescriptions do
  use Ecto.Migration

  def change do
    create table(:room_descriptions) do
      add :body, :string
      add :room_id, references(:rooms, on_delete: :nothing)

      timestamps()
    end

    create index(:room_descriptions, [:room_id])
  end
end
