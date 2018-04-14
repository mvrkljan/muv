defmodule Mudverse.Repo.Migrations.CreateFeatures do
  use Ecto.Migration

  def change do
    create table(:features) do

      timestamps()
    end

  end
end
