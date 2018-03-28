defmodule Mudverse.Rooms.ConditionState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{ConditionSet, State}

  schema "condition_states" do
    field :active?, :boolean, default: true
    field :operator, Mudverse.Support.AtomType, default: :and
    belongs_to :condition_set, ConditionSet
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(condition_state, attrs) do
    condition_state
    |> cast(attrs, [])
    |> validate_required([])
    |> put_assoc(:condition_set, attrs[:condition_set], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
