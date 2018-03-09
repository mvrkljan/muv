defmodule Mudverse do
  @moduledoc """
  Documentation for Mudverse.
  """

  alias Mudverse.{Character, Room, Rooms}

  def start_game() do
    Character.start_link(1)
    Room.start_link(Rooms.room(1))
  end

  def cmd(:look) do
    room = current_room()
    description = Room.get(room, :description)
    title = Room.get(room, :title)
    exits = Room.get(room, :exits)

    %{
      title: title,
      description: description,
      exits: exits
    }
  end

  def cmd(:look, name) do
    case Room.get(current_room(), :points_of_interest)
         |> Enum.find(fn poi -> poi.name == name end) do
      nil -> IO.puts("There is no #{name} here.")
      poi -> IO.puts("You look at #{poi.name}:\n#{poi.description}")
    end
  end

  def cmd(:go, name) do
    case Room.get(current_room(), :exits)
         |> Enum.find(fn exit -> exit.ref == name end) do
      nil ->
        IO.puts("There is no #{name} to go to.")

      exit ->
        case String.to_atom("room_#{exit.room}")
             |> Process.whereis() do
          nil -> Room.start_link(Rooms.room(exit.room))
          pid -> pid
        end

        player = Process.whereis(:player)
        Character.set(player, :location, exit.room)

        IO.puts("You move to #{exit.ref}.")
        cmd(:look)
    end
  end

  defp current_room() do
    player = Process.whereis(:player)
    room = String.to_atom("room_#{Character.get(player, :location)}")
    Process.whereis(room)
  end
end