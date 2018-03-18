defmodule Mudverse.Rooms.Condition do
  use Ecto.Schema
  import Ecto.Changeset


  schema "conditions" do
    field :reference, :string

    timestamps()
  end

  @doc false
  def changeset(condition, attrs) do
    condition
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
  end
end
