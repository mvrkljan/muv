defmodule Mudverse.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :reference, :string

      timestamps()
    end

  end
end
