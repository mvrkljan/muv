defmodule Mudverse.Repo.Migrations.CreateExitsFeatures do
  use Ecto.Migration

  def change do
    create table(:exits_features, primary_key: false) do
      add :exit_id, references(:exits, on_delete: :delete_all)
      add :feature_id, references(:features, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:exits_features, [:exit_id])
    create index(:exits_features, [:feature_id], unique: true)
  end
end
