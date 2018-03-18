defmodule Mudverse.Repo.Migrations.CreateContentsConditions do
  use Ecto.Migration

  def change do
    create table(:contents_conditions) do
      add :content_id, references(:contents, on_delete: :delete_all)
      add :condition_id, references(:conditions, on_delete: :delete_all)

      timestamps()
    end

    create index(:contents_conditions, [:content_id])
    create index(:contents_conditions, [:condition_id], unique: true)
  end
end
