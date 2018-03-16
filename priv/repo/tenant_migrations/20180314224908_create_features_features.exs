defmodule Mudverse.Repo.Migrations.CreateFeaturesFeatures do
  use Ecto.Migration

  def change do
    create table(:features_features) do
      add :parent_id, references(:features, on_delete: :nothing)
      add :feature_id, references(:features, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:features_features, [:parent_id])
    create index(:features_features, [:feature_id], unique: true)
  end
end
