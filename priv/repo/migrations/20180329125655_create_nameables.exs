defmodule Mudverse.Repo.Migrations.CreateNameables do
  use Ecto.Migration

  def change do
    create table(:nameables) do

      timestamps()
    end

  end
end
