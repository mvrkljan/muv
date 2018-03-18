defmodule Mudverse.Repo.Migrations.CreateConditions do
  use Ecto.Migration

  def change do
    create table(:conditions) do
      add :reference, :string

      timestamps()
    end

  end
end
