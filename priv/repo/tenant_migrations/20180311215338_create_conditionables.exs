defmodule Mudverse.Repo.Migrations.CreateConditionables do
  use Ecto.Migration

  def change do
    create table(:conditionables) do

      timestamps(updated_at: false)
    end

  end
end
