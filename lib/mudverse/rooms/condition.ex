defmodule Mudverse.Rooms.Condition do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, ConditioningState}

  schema "conditions" do
    field :reference, :string

    belongs_to :conditionable, Conditionable
    has_one :conditioning_state, ConditioningState

    timestamps()
  end

  @doc false
  def changeset(condition, attrs) do
    condition
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
    |> put_assoc(:conditioning_state, attrs[:conditioning_state])
  end
end
