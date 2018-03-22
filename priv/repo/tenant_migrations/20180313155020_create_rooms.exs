defmodule Mudverse.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :reference, :string
      add :describable_id, references(:describables, on_delete: :delete_all)
      add :featurable_id, references(:featurables, on_delete: :delete_all)
      add :nameable_id, references(:nameables, on_delete: :delete_all)
      add :stateable_id, references(:stateables, on_delete: :delete_all)

      timestamps()
    end

  end
end
