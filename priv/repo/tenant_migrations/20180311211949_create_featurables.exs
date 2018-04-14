defmodule Mudverse.Repo.Migrations.CreateFeaturables do
  use Ecto.Migration

  def change do
    create table(:featurables) do
      add :type, :string, null: false

      timestamps(updated_at: false)
    end

  end
end
