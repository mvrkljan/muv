defmodule Mudverse.Rooms.StatePrerequisiteState do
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
  def changeset(state_prerequisite_state, attrs) do
    state_prerequisite_state
    |> cast(attrs, [])
    |> put_assoc(:parent, attrs[:parent], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
