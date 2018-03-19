defmodule Mudverse.Rooms.RoomDescription do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Content, Room}

  @primary_key false
  schema "rooms_descriptions" do
    belongs_to :room, Room
    belongs_to :description, Content

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(room_description, attrs) do
    room_description
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:description, attrs[:description], required: true)
  end
end
