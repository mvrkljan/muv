defmodule Mudverse.Rooms.Nameable do
  use Ecto.Schema
  import Ecto.Changeset


  schema "nameables" do

    timestamps()
  end

  @doc false
  def changeset(nameable, attrs) do
    nameable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
