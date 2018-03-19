defmodule Mudverse.Rooms.NameCondition do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Name, Condition}

  @primary_key false
  schema "names_conditions" do
    belongs_to :name, Name
    belongs_to :condition, Condition

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(name_condition, attrs) do
    name_condition
    |> cast(attrs, [])
    |> put_assoc(:name, attrs[:name], required: true)
    |> put_assoc(:condition, attrs[:condition], required: true)
  end
end
