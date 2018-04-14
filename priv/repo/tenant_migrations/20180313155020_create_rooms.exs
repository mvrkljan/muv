defmodule Mudverse.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :reference, :string, null: false
      add :describable_id, references(:describables, on_delete: :restrict)
      add :featurable_id, references(:featurables, on_delete: :restrict)
      add :nameable_id, references(:nameables, on_delete: :restrict)
      add :stateable_id, references(:stateables, on_delete: :restrict)
      add :region_id, references(:regions, on_delete: :restrict)

      timestamps()
    end

    create index(:rooms, [:describable_id], unique: true)
    create index(:rooms, [:featurable_id], unique: true)
    create index(:rooms, [:nameable_id], unique: true)
    create index(:rooms, [:region_id])
    create index(:rooms, [:stateable_id], unique: true)
  end
end
