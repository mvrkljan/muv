defmodule Mudverse.Repo.Migrations.CreateFeaturesFeatures do
  use Ecto.Migration

  def change do
    create table(:features_features, primary_key: false) do
      add :parent_id, references(:features, on_delete: :delete_all)
      add :feature_id, references(:features, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:features_features, [:parent_id])
    create index(:features_features, [:feature_id], unique: true)
  end
end
