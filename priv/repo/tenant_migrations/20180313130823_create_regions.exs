defmodule Mudverse.Repo.Migrations.CreateRegions do
  use Ecto.Migration

  def change do
    create table(:regions) do
      add :reference, :string
      add :describable_id, references(:describables, on_delete: :restrict)
      add :nameable_id, references(:nameables, on_delete: :restrict)
      add :stateable_id, references(:stateables, on_delete: :restrict)

      timestamps()
    end

    create index(:regions, [:describable_id], unique: true)
    create index(:regions, [:nameable_id], unique: true)
    create index(:regions, [:stateable_id], unique: true)
  end
end
