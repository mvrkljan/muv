defmodule Mudverse.Rooms.Featurable do
  use Ecto.Schema
  import Ecto.Changeset


  schema "featurables" do

    timestamps()
  end

  @doc false
  def changeset(featurable, attrs) do
    featurable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
