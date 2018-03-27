defmodule Mudverse.Rooms.Conditionable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.ConditionSet

  schema "conditionables" do
    has_many :condition_sets, ConditionSet

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(conditionable, attrs) do
    conditionable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
