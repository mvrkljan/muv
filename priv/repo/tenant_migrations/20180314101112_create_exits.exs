defmodule Mudverse.Repo.Migrations.CreateExits do
  use Ecto.Migration

  def change do
    create table(:exits) do
      add :reference, :string
      add :index, :integer
      add :room_id, references(:rooms, on_delete: :nothing)
      add :exit_id, references(:exits, on_delete: :nothing)

      timestamps()
    end

    create index(:exits, [:room_id])
    create index(:exits, [:exit_id])
    create unique_index(:exits, [:index, :room_id])
  end
end
