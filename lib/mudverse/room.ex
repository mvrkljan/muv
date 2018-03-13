defmodule Mudverse.Room.RoomServer do
  use GenServer

  def start_link(room) do
    GenServer.start_link(__MODULE__, room, name: String.to_atom("room_#{room.id}"))
  end

  def get(pid, property) do
    GenServer.call(pid, {:get, property})
  end

  def handle_call({:get, property}, _from, room) do
    {:reply, Map.get(room, property), room}
  end
end
