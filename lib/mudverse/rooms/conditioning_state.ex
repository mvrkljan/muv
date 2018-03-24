defmodule Mudverse.Rooms.ConditioningState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Condition, State}

  schema "conditioning_states" do
    belongs_to :condition, Condition
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(conditioning_state, attrs) do
    conditioning_state
    |> cast(attrs, [])
    |> validate_required([])
    |> put_assoc(:condition, attrs[:condition], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
