defmodule Mudverse.Rooms.Name do
  use Ecto.Schema
  import Ecto.Changeset


  schema "room_names" do
    field :body, :string
    field :room_id, :id

    timestamps()
  end

  @doc false
  def changeset(name, attrs) do
    name
    |> cast(attrs, [:body])
    |> validate_required([:body])
  end
end
