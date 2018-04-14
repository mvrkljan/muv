defmodule Mudverse.Admin.Stateable do
  use Ecto.Schema
  import Ecto.Changeset


  schema "stateables" do

    timestamps()
  end

  @doc false
  def changeset(stateable, attrs) do
    stateable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
