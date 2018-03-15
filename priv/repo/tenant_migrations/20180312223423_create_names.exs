defmodule Mudverse.Repo.Migrations.CreateNames do
  use Ecto.Migration

  def change do
    create table(:names) do
      add :text, :string

      timestamps()
    end

  end
end
