defmodule Mudverse.Repo.Migrations.CreateRegions do
  use Ecto.Migration

  def change do
    create table(:regions) do

      timestamps()
    end

  end
end
