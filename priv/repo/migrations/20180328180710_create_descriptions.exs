defmodule Mudverse.Repo.Migrations.CreateDescriptions do
  use Ecto.Migration

  def change do
    create table(:descriptions) do
      add :body, :map

      timestamps()
    end

  end
end
