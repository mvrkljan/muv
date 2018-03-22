defmodule Mudverse.Repo.Migrations.CreateFeaturables do
  use Ecto.Migration

  def change do
    create table(:featurables) do

      timestamps(updated_at: false)
    end

  end
end
