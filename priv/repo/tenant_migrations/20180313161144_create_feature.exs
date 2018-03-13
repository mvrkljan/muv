defmodule Mudverse.Repo.Migrations.CreateFeature do
  use Ecto.Migration

  def change do
    create table(:feature) do
      add :default_name, :string
      add :default_description, :string
      add :room_id, references(:rooms, on_delete: :nothing)

      timestamps()
    end

    create index(:feature, [:room_id])
  end
end
