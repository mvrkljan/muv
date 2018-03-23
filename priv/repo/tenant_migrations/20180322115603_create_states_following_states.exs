defmodule Mudverse.Repo.Migrations.CreateStatesFollowingStates do
  use Ecto.Migration

  def change do
    create table(:states_following_states, primary_key: false) do
      add :parent_id, references(:states, on_delete: :delete_all)
      add :state_id, references(:states, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:states_following_states, [:parent_id])
    create index(:states_following_states, [:state_id])
  end
end
