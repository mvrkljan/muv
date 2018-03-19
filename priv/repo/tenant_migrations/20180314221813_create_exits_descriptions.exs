defmodule Mudverse.Repo.Migrations.CreateExitsDescriptions do
  use Ecto.Migration

  def change do
    create table(:exits_descriptions, primary_key: false) do
      add :exit_id, references(:exits, on_delete: :delete_all)
      add :description_id, references(:contents, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:exits_descriptions, [:exit_id])
    create index(:exits_descriptions, [:description_id], unique: true)
  end
end
