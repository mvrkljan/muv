defmodule Mudverse.Repo.Migrations.CreateStates do
  use Ecto.Migration

  def change do
    create table(:states) do
      add :name, :string
      add :state_type_id, references(:state_types, on_delete: :restrict)

      timestamps()
    end

  end
end
