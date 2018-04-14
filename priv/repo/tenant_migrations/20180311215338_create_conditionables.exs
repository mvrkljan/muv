defmodule Mudverse.Repo.Migrations.CreateConditionables do
  use Ecto.Migration

  def change do
    create table(:conditionables) do
      add :type, :string, null: false
      add :operator, :string, default: "and"

      timestamps(updated_at: false)
    end

  end
end
