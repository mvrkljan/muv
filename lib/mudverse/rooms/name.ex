defmodule Mudverse.Rooms.Name do
  use Ecto.Schema
  import Ecto.Changeset

  schema "names" do
    field :text, :string

    timestamps()
  end

  @doc false
  def changeset(name, attrs) do
    name
    |> cast(attrs, [:text])
    |> validate_required([:text])
  end
end
