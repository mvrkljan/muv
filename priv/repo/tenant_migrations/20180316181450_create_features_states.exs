defmodule Mudverse.Repo.Migrations.CreateFeaturesStates do
  use Ecto.Migration

  def change do
    create table(:features_states) do
      add :feature_id, references(:features, on_delete: :nothing)
      add :state_id, references(:states, on_delete: :nothing)

      timestamps()
    end

    create index(:features_states, [:feature_id])
    create index(:features_states, [:state_id], unique: true)
  end
end
