defmodule Mudverse.Repo.Migrations.CreateNamesConditions do
  use Ecto.Migration

  def change do
    create table(:names_conditions, primary_key: false) do
      add :name_id, references(:names, on_delete: :delete_all)
      add :condition_id, references(:conditions, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:names_conditions, [:name_id])
    create index(:names_conditions, [:condition_id], unique: true)
  end
end
