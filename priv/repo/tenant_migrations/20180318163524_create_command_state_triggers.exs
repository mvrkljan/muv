defmodule Mudverse.Repo.Migrations.CreateCommandStateTriggers do
  use Ecto.Migration

  def change do
    create table(:command_state_triggers) do
      add :command, :string
      add :options, :map
      add :triggered?, :boolean
      add :duration, :integer
      add :state_trigger_id, references(:state_triggers, on_delete: :delete_all)

      timestamps()
    end

    create index(:command_state_triggers, [:state_trigger_id], unique: true)
  end
end
