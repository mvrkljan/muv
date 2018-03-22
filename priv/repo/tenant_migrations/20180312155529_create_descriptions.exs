defmodule Mudverse.Repo.Migrations.CreateDescriptions do
  use Ecto.Migration

  def change do
    create table(:descriptions) do
      add :body, :map
      add :conditionable_id, references(:conditionables, on_delete: :delete_all)
      add :describable_id, references(:describables, on_delete: :delete_all)

      timestamps()
    end
  end
end
