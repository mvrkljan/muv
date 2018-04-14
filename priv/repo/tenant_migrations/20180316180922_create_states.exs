defmodule Mudverse.Repo.Migrations.CreateStates do
  use Ecto.Migration

  def change do
    create table(:states) do
      add :active?, :boolean, default: false, null: false
      add :reference, :string, null: false
      add :duration, :integer
      add :state_type, :string, null: false
      add :describable_id, references(:describables, on_delete: :restrict)
      add :conditionable_id, references(:conditionables, on_delete: :restrict)
      add :stateable_id, references(:stateables, on_delete: :delete_all)

      timestamps()
    end

    create index(:states, [:describable_id], unique: true)
    create index(:states, [:conditionable_id], unique: true)
    create index(:states, [:stateable_id])
  end
end
