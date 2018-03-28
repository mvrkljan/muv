defmodule Mudverse.Admin.Room do
  use Ecto.Schema
  import Ecto.Changeset


  schema "rooms" do
    field :reference, :string

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
  end
end
