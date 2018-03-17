defmodule Mudverse.Repo.Migrations.CreateNamesConditions do
  use Ecto.Migration

  def change do
    create table(:names_conditions) do
      add :name_id, references(:names, on_delete: :nothing)
      add :condition_id, references(:conditions, on_delete: :nothing)

      timestamps()
    end

    create index(:names_conditions, [:name_id])
    create index(:names_conditions, [:condition_id], unique: true)
  end
end
