defmodule Mudverse.Repo.Migrations.CreateExitsActiveStates do
  use Ecto.Migration

  def change do
    create table(:exits_active_states, primary_key: false) do
      add :exit_id, references(:exits, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:exits_active_states, [:exit_id])
    create index(:exits_active_states, [:state_id])
  end
end
