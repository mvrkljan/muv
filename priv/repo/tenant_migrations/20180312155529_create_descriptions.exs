defmodule Mudverse.Repo.Migrations.CreateDescriptions do
  use Ecto.Migration

  def change do
    create table(:descriptions) do
      add :index, :integer, null: false
      add :body, :map
      add :conditionable_id, references(:conditionables, on_delete: :restrict)
      add :describable_id, references(:describables, on_delete: :delete_all)

      timestamps()
    end

    create index(:descriptions, [:index, :describable_id], unique: true)
    create index(:descriptions, [:conditionable_id], unique: true)
    create index(:descriptions, [:describable_id])
  end
end
