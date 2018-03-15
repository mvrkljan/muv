defmodule Mudverse.Repo.Migrations.CreateFeature do
  use Ecto.Migration

  def change do
    create table(:features) do
      add :reference, :string

      timestamps()
    end
  end
end
