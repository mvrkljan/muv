defmodule Mudverse.Rooms.RoomTitle do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Room, Content}

  @primary_key false
  schema "rooms_titles" do
    belongs_to :room, Room
    belongs_to :title, Content

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(room_title, attrs) do
    room_title
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:title, attrs[:title], required: true)
  end
end
