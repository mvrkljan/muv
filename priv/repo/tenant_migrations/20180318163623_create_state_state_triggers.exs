defmodule Mudverse.Repo.Migrations.CreateStateStateTriggers do
  use Ecto.Migration

  def change do
    create table(:state_state_triggers) do
      add :active, :boolean, default: true, null: false
      add :options, :map
      add :state_trigger_id, references(:state_triggers, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps()
    end

    create index(:state_state_triggers, [:state_trigger_id], unique: true)
    create index(:state_state_triggers, [:state_id])
  end
end
