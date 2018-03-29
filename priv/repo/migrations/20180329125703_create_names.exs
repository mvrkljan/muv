defmodule Mudverse.Repo.Migrations.CreateNames do
  use Ecto.Migration

  def change do
    create table(:names) do

      timestamps()
    end

  end
end
