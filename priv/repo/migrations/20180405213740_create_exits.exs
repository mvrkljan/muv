defmodule Mudverse.Repo.Migrations.CreateExits do
  use Ecto.Migration

  def change do
    create table(:exits) do

      timestamps()
    end

  end
end
