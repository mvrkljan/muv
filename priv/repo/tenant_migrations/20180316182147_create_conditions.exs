defmodule Mudverse.Repo.Migrations.CreateConditions do
  use Ecto.Migration

  def change do
    create table(:conditions) do
      add :reference, :string
      add :conditionable_id, references(:conditionables, on_delete: :delete_all)

      timestamps()
    end

    create index(:conditions, [:conditionable_id])
  end
end
