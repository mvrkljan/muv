defmodule Mudverse.Rooms.DescriptionCondition do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Description, Condition}

  @primary_key false
  schema "descriptions_conditions" do
    belongs_to :description, Description
    belongs_to :condition, Condition

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(description_condition, attrs) do
    description_condition
    |> cast(attrs, [])
    |> put_assoc(:description, attrs[:description], required: true)
    |> put_assoc(:condition, attrs[:condition], required: true)
  end
end
