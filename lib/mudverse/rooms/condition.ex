defmodule Mudverse.Rooms.Condition do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.Conditionable

  schema "conditions" do
    field :reference, :string

    belongs_to :conditionable, Conditionable

    timestamps()
  end

  @doc false
  def changeset(condition, attrs) do
    condition
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
  end
end
