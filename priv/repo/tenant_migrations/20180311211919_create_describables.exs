defmodule Mudverse.Repo.Migrations.CreateDescribables do
  use Ecto.Migration

  def change do
    create table(:describables) do
      add :type, :string, null: false

      timestamps(updated_at: false)
    end

  end
end
