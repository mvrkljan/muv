defmodule Mudverse.Rooms.RoomActiveState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Room, State}

  @primary_key false
  schema "rooms_active_states" do
    belongs_to :room, Room
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(room_active_state, attrs) do
    room_active_state
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
