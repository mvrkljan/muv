defmodule Mudverse.Repo.Migrations.CreateConditionSets do
  use Ecto.Migration

  def change do
    create table(:condition_sets) do
      add :operator, :string, default: "and"
      add :parent_conditionable_id, references(:conditionables, on_delete: :delete_all)
      add :conditionable_id, references(:conditionables, on_delete: :restrict)

      timestamps()
    end

    create index(:condition_sets, [:conditionable_id])
    create index(:condition_sets, [:parent_conditionable_id])
  end
end
