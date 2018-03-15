defmodule Mudverse.Repo.Migrations.CreateContents do
  use Ecto.Migration

  def change do
    create table(:contents) do
      add :body, :map

      timestamps()
    end
  end
end
