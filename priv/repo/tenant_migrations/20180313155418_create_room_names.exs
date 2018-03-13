defmodule Mudverse.Repo.Migrations.CreateRoomNames do
  use Ecto.Migration

  def change do
    create table(:room_names) do
      add :body, :string
      add :room_id, references(:rooms, on_delete: :nothing)

      timestamps()
    end

    create index(:room_names, [:room_id])
  end
end
