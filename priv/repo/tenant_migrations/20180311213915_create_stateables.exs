defmodule Mudverse.Repo.Migrations.CreateStateables do
  use Ecto.Migration

  def change do
    create table(:stateables) do
      add :type, :string, null: false

      timestamps(updated_at: false)
    end

  end
end
