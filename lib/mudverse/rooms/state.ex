defmodule Mudverse.Rooms.State do
  @moduledoc """
  The State struct represents a possible state one entity can be in. State is usually triggered
  by an action, a command. State can have prerequisite states and allowed states the entity can
  transition from and to.
  """
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{State, Stateable, StateType}

  schema "states" do
    field :name, :string

    belongs_to :state_type, StateType
    belongs_to :stateable, Stateable
    many_to_many :allowed_states, State, join_through: "states_allowed_states", join_keys: [parent_id: :id, state_id: :id]
    many_to_many :prerequisite_states, State, join_through: "states_prerequisite_states", join_keys: [parent_id: :id, state_id: :id]

    timestamps()
  end

  @doc false
  def changeset(state, attrs) do
    state
    |> cast(attrs, [:name])
    |> validate_required([:name])
    |> put_assoc(:state_type, attrs[:state_type], required: true)
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
