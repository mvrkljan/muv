defmodule Mudverse.Repo.Migrations.CreateFeaturesNames do
  use Ecto.Migration

  def change do
    create table(:features_names, primary_key: false) do
      add :feature_id, references(:features, on_delete: :delete_all)
      add :name_id, references(:names, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:features_names, [:feature_id])
    create index(:features_names, [:name_id], unique: true)
  end
end
