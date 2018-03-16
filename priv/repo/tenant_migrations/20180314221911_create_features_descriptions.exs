defmodule Mudverse.Repo.Migrations.CreateFeaturesDescriptions do
  use Ecto.Migration

  def change do
    create table(:features_descriptions) do
      add :feature_id, references(:features, on_delete: :nothing)
      add :description_id, references(:contents, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:features_descriptions, [:feature_id])
    create index(:features_descriptions, [:description_id], unique: true)
  end
end
