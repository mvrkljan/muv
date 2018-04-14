defmodule Mudverse.Repo.Migrations.CreateExits do
  use Ecto.Migration

  def change do
    create table(:exits) do
      add :reference, :string, null: false
      add :index, :integer, null: false
      add :room_id, references(:rooms, on_delete: :delete_all)
      add :exit_id, references(:exits, on_delete: :nilify_all)
      add :conditionable_id, references(:conditionables, on_delete: :restrict)
      add :describable_id, references(:describables, on_delete: :restrict)
      add :featurable_id, references(:featurables, on_delete: :restrict)
      add :nameable_id, references(:nameables, on_delete: :restrict)
      add :stateable_id, references(:stateables, on_delete: :restrict)

      timestamps()
    end

    create index(:exits, [:room_id])
    create index(:exits, [:exit_id])
    create index(:exits, [:index, :room_id], unique: true)
    create index(:exits, [:describable_id], unique: true)
    create index(:exits, [:featurable_id], unique: true)
    create index(:exits, [:nameable_id], unique: true)
    create index(:exits, [:stateable_id], unique: true)
  end
end
