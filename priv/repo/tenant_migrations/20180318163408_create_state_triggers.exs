defmodule Mudverse.Repo.Migrations.CreateStateTriggers do
  use Ecto.Migration

  def change do
    create table(:state_triggers) do
      add :reference, :string
      add :index, :integer
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps()
    end

    create index(:state_triggers, [:state_id])
  end
end
