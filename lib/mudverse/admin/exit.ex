defmodule Mudverse.Admin.Exit do
  use Ecto.Schema
  import Ecto.Changeset


  schema "exits" do

    timestamps()
  end

  @doc false
  def changeset(exit, attrs) do
    exit
    |> cast(attrs, [])
    |> validate_required([])
  end
end
