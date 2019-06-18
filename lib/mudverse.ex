defmodule Mudverse do
  @moduledoc """
  Documentation for Mudverse.
  """

  alias Mudverse.Character
  alias Mudverse.Room.RoomServer
  alias Mudverse.Rooms.DB

  def start_game() do
    Character.start_link(1)
    RoomServer.start_link(Mudverse.Rooms.get_room!(1, "tp"))
  end

  def cmd(command) when is_binary(command) do
    conn = Mudverse.Conn.set_command(%Mudverse.Conn{}, command)
    room = RoomServer.get(current_room())
    Mudverse.Commands.CommandProcessor.process(conn, %{room: room})
  end

  defp current_room() do
    player = Process.whereis(:player)
    room = String.to_atom("room_#{Character.get(player, :location)}")
    Process.whereis(room)
  end
end
