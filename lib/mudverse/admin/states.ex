defmodule Mudverse.Admin.States do
  use Ecto.Schema
  import Ecto.Changeset


  schema "states" do

    timestamps()
  end

  @doc false
  def changeset(states, attrs) do
    states
    |> cast(attrs, [])
    |> validate_required([])
  end
end
