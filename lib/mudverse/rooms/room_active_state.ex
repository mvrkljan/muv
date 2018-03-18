defmodule Mudverse.Rooms.RoomActiveState do
  use Ecto.Schema
  import Ecto.Changeset


  schema "rooms_active_states" do
    field :room_id, :id
    field :state_id, :id

    timestamps()
  end

  @doc false
  def changeset(room_active_state, attrs) do
    room_active_state
    |> cast(attrs, [])
    |> validate_required([])
  end
end
