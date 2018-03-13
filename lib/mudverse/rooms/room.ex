defmodule Mudverse.Rooms.Room do
  use Ecto.Schema
  import Ecto.Changeset


  schema "rooms" do
    field :default_description, :string
    field :default_title, :string
    field :reference, :string

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:reference, :default_title, :default_description])
    |> validate_required([:reference, :default_title, :default_description])
  end
end
