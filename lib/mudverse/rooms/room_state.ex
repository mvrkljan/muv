defmodule Mudverse.Rooms.RoomState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Room, State}

  @primary_key false
  schema "rooms_states" do
    belongs_to :room, Room
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(room_state, attrs) do
    room_state
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
