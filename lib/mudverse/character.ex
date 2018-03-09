defmodule Mudverse.Character do
  use GenServer

  def start_link(room_id) do
    GenServer.start_link(__MODULE__, room_id, name: :player)
  end

  def init(room_id) do
    {:ok,
     %{
       location: room_id
     }}
  end

  def get(pid, property) do
    GenServer.call(pid, {:get, property})
  end

  def handle_call({:get, property}, _from, room) do
    {:reply, Map.get(room, property), room}
  end

  def set(pid, property, value) do
    GenServer.call(pid, {:set, property, value})
  end

  def handle_call({:set, property, value}, _from, room) do
    room = Map.put(room, property, value)
    {:reply, value, room}
  end
end
