defmodule Mudverse.Rooms.Description do
  use Ecto.Schema
  import Ecto.Changeset


  schema "room_descriptions" do
    field :body, :string
    field :room_id, :id

    timestamps()
  end

  @doc false
  def changeset(description, attrs) do
    description
    |> cast(attrs, [:body])
    |> validate_required([:body])
  end
end
