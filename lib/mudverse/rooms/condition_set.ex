defmodule Mudverse.Rooms.ConditionSet do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, ConditionState}

  schema "condition_sets" do
    field :operator, Mudverse.Support.AtomType, default: :add
    belongs_to :conditionable, Conditionable
    has_many :condition_sets, through: [:conditionable, :condition_sets]
    has_many :condition_states, ConditionState
    belongs_to :parent_conditionable, Conditionable

    timestamps()
  end

  @doc false
  def changeset(condition_set, attrs) do
    condition_set
    |> cast(attrs, [:operator])
    |> validate_required([])
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
  end
end
