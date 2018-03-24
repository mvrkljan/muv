defmodule Mudverse.Rooms.Support.StatePrerequisiteState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.State

  @primary_key false
  schema "states_prerequisite_states" do
    belongs_to :parent, State
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(state, attrs) do
    state
    |> cast(attrs, [:parent_state_id, :state_id])
    |> validate_required([:parent_state_id, :state_id])
  end
end
