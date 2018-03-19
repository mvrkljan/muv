defmodule Mudverse.Repo.Migrations.CreateRoomsStates do
  use Ecto.Migration

  def change do
    create table(:rooms_states, primary_key: false) do
      add :room_id, references(:rooms, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:rooms_states, [:room_id])
    create index(:rooms_states, [:state_id], unique: true)
  end
end
