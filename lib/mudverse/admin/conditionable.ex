defmodule Mudverse.Admin.Conditionable do
  use Ecto.Schema
  import Ecto.Changeset


  schema "conditionables" do

    timestamps()
  end

  @doc false
  def changeset(conditionable, attrs) do
    conditionable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
