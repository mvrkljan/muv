defmodule Mudverse.Repo.Migrations.CreateConditionStates do
  use Ecto.Migration

  def change do
    create table(:condition_states) do
      add :condition_set_id, references(:condition_sets, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :nothing)
      add :active?, :boolean, default: true
      add :operator, :string, default: "and"

      timestamps(updated_at: false)
    end

    create index(:condition_states, [:condition_set_id])
    create index(:condition_states, [:state_id])
  end
end
