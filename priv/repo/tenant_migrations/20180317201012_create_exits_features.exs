defmodule Mudverse.Repo.Migrations.CreateExitsFeatures do
  use Ecto.Migration

  def change do
    create table(:exits_features) do
      add :exit_id, references(:exits, on_delete: :nothing)
      add :feature_id, references(:features, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:exits_features, [:exit_id])
    create index(:exits_features, [:feature_id], unique: true)
  end
end
