defmodule Mudverse.Repo.Migrations.CreateNames do
  use Ecto.Migration

  def change do
    create table(:names) do
      add :index, :integer, null: false
      add :text, :string
      add :conditionable_id, references(:conditionables, on_delete: :restrict)
      add :nameable_id, references(:nameables, on_delete: :delete_all)

      timestamps()
    end

    create index(:names, [:index, :nameable_id], unique: true)
    create index(:names, [:conditionable_id], unique: true)
    create index(:names, [:nameable_id])
  end
end
