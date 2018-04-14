defmodule Mudverse.Repo.Migrations.CreateNameables do
  use Ecto.Migration

  def change do
    create table(:nameables) do
      add :type, :string, null: false

      timestamps(updated_at: false)
    end

  end
end
