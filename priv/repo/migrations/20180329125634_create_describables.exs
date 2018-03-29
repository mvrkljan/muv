defmodule Mudverse.Repo.Migrations.CreateDescribables do
  use Ecto.Migration

  def change do
    create table(:describables) do

      timestamps()
    end

  end
end
