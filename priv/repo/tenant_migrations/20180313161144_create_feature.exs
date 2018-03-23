defmodule Mudverse.Repo.Migrations.CreateFeature do
  use Ecto.Migration

  def change do
    create table(:features) do
      add :reference, :string
      add :describable_id, references(:describables, on_delete: :delete_all)
      add :parent_featurable_id, references(:featurables, on_delete: :delete_all)
      add :featurable_id, references(:featurables, on_delete: :delete_all)
      add :nameable_id, references(:nameables, on_delete: :delete_all)
      add :stateable_id, references(:stateables, on_delete: :delete_all)

      timestamps()
    end

    create index(:features, [:describable_id], unique: true)
    create index(:features, [:featurable_id], unique: true)
    create index(:features, [:nameable_id], unique: true)
    create index(:features, [:stateable_id], unique: true)
  end
end
