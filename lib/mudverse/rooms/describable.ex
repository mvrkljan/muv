defmodule Mudverse.Rooms.Describable do
  use Ecto.Schema
  import Ecto.Changeset


  schema "describables" do

    timestamps()
  end

  @doc false
  def changeset(describable, attrs) do
    describable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
