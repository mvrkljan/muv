defmodule Mudverse.Repo.Migrations.CreateFeaturesDescriptions do
  use Ecto.Migration

  def change do
    create table(:features_descriptions, primary_key: false) do
      add :feature_id, references(:features, on_delete: :delete_all)
      add :description_id, references(:contents, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:features_descriptions, [:feature_id])
    create index(:features_descriptions, [:description_id], unique: true)
  end
end
