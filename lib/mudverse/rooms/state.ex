defmodule Mudverse.Rooms.State do
  @moduledoc """
  The State struct represents a possible state one entity can be in. State is usually triggered
  by an action, a command. State can have prerequisite states and allowed states the entity can
  transition from and to.
  """
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, Describable, State, Stateable}

  schema "states" do
    field :active?, :boolean, default: false
    field :duration, :integer
    field :reference, :string
    field :state_type, Mudverse.Support.AtomType, default: :standard

    belongs_to :conditionable, Conditionable
    has_many :conditions, through: [:conditionable, :conditions]
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :stateable, Stateable
    many_to_many :allowed_states, State, join_through: Mudverse.Rooms.Support.StateAllowedState, join_keys: [parent_id: :id, state_id: :id]
    many_to_many :following_states, State, join_through: Mudverse.Rooms.Support.StateFollowingState, join_keys: [parent_id: :id, state_id: :id]
    many_to_many :prerequisite_states, State, join_through: Mudverse.Rooms.Support.StatePrerequisiteState, join_keys: [parent_id: :id, state_id: :id]

    timestamps()
  end

  @doc false
  def changeset(state, attrs) do
    state
    |> cast(attrs, [:active?, :duration, :reference, :state_type])
    |> validate_required([:state_type])
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
    |> put_assoc(:describable, attrs[:describable], required: true)
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
