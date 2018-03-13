defmodule Mudverse.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :reference, :string
      add :default_title, :string
      add :default_description, :string

      timestamps()
    end

  end
end
