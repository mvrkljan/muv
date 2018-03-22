defmodule Mudverse.Rooms.Conditionable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.Condition

  schema "conditionables" do
    has_many :conditions, Condition

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(conditionable, attrs) do
    conditionable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
