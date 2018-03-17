defmodule Mudverse.Repo.Migrations.CreateRoomsStates do
  use Ecto.Migration

  def change do
    create table(:rooms_states) do
      add :room_id, references(:rooms, on_delete: :nothing)
      add :state_id, references(:states, on_delete: :nothing)

      timestamps()
    end

    create index(:rooms_states, [:room_id])
    create index(:rooms_states, [:state_id], unique: true)
  end
end
