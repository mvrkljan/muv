defmodule Mudverse.Rooms.State do
  @moduledoc """
  The State struct represents a possible state one entity can be in. State is usually triggered
  by an action, a command. State can have prerequisite states and allowed states the entity can
  transition from and to.
  """
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{StateAllowedState, StatePrerequisiteState, StateType}

  schema "states" do
    field :name, :string
    belongs_to :state_type, StateType
    has_many :states_allowed_states, StateAllowedState
    has_many :allowed_states, through: [:states_allowed_states, :state]
    has_many :states_prerequisite_states, StatePrerequisiteState
    has_many :prerequisite_states, through: [:states_prerequisite_states, :state]

    timestamps()
  end

  @doc false
  def changeset(state, attrs) do
    state
    |> cast(attrs, [:name])
    |> validate_required([:name])
    |> put_assoc(:state_type, attrs[:state_type], required: true)
  end
end
