defmodule Mudverse.Repo.Migrations.CreateExitsNames do
  use Ecto.Migration

  def change do
    create table(:exits_names) do
      add :exit_id, references(:exits, on_delete: :nothing)
      add :name_id, references(:names, on_delete: :nothing)

      timestamps(updated_at: false)
    end

    create index(:exits_names, [:exit_id])
    create index(:exits_names, [:name_id], unique: true)
  end
end
