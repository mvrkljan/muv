defmodule Mudverse.Repo.Migrations.CreateStateTypes do
  use Ecto.Migration

  def change do
    create table(:state_types) do
      add :name, :string

      timestamps()
    end

  end
end
