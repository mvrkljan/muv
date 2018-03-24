defmodule Mudverse.Repo.Migrations.CreateConditioningStates do
  use Ecto.Migration

  def change do
    create table(:conditioning_states) do
      add :condition_id, references(:conditions, on_delete: :nothing)
      add :state_id, references(:states, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:conditioning_states, [:condition_id], unique: true)
    create index(:conditioning_states, [:state_id])
  end
end
