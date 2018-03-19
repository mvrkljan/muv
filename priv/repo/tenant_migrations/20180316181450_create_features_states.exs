defmodule Mudverse.Repo.Migrations.CreateFeaturesStates do
  use Ecto.Migration

  def change do
    create table(:features_states, primary_key: false) do
      add :feature_id, references(:features, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:features_states, [:feature_id])
    create index(:features_states, [:state_id], unique: true)
  end
end
