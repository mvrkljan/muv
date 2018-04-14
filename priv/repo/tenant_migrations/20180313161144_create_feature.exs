defmodule Mudverse.Repo.Migrations.CreateFeature do
  use Ecto.Migration

  def change do
    create table(:features) do
      add :reference, :string
      add :conditionable_id, references(:conditionables, on_delete: :restrict)
      add :describable_id, references(:describables, on_delete: :restrict)
      add :featurable_id, references(:featurables, on_delete: :restrict)
      add :nameable_id, references(:nameables, on_delete: :restrict)
      add :parent_featurable_id, references(:featurables, on_delete: :delete_all)
      add :stateable_id, references(:stateables, on_delete: :restrict)

      timestamps()
    end

    create index(:features, [:describable_id], unique: true)
    create index(:features, [:featurable_id], unique: true)
    create index(:features, [:nameable_id], unique: true)
    create index(:features, [:parent_featurable_id])
    create index(:features, [:stateable_id], unique: true)
  end
end
