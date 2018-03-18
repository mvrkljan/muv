defmodule Mudverse.Rooms.StateType do
  use Ecto.Schema
  import Ecto.Changeset


  schema "state_types" do
    field :name, :string

    timestamps()
  end

  @doc false
  def changeset(state_type, attrs) do
    state_type
    |> cast(attrs, [:name])
    |> validate_required([:name])
  end
end
