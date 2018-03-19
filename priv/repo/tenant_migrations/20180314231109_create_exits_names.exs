defmodule Mudverse.Repo.Migrations.CreateExitsNames do
  use Ecto.Migration

  def change do
    create table(:exits_names, primary_key: false) do
      add :exit_id, references(:exits, on_delete: :delete_all)
      add :name_id, references(:names, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:exits_names, [:exit_id])
    create index(:exits_names, [:name_id], unique: true)
  end
end
