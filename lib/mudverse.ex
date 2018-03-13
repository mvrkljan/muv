defmodule Mudverse do
  @moduledoc """
  Documentation for Mudverse.
  """

  alias Mudverse.Character
  alias Mudverse.Room.RoomServer
  alias Mudverse.Rooms.DB

  @commands [
    {:look, ["look", "l"]},
    {:go, ["go", "g"]},
    {:say, ["say", "s"]},
    {:emote, ["emote", "e"]},
    {:touch, ["touch", "t"]}
  ]

  def start_game() do
    Character.start_link(1)
    RoomServer.start_link(DB.room(1))
  end

  def cmd(command) when is_binary(command) do
    [command, params] =
      case String.match?(command, ~r/\s/) do
        true -> String.split(command, ~r/\s/, parts: 2, trim: true)
        false -> [command, nil]
      end

    # Refactor, must be more flexible and not fail on unknown command
    command =
      @commands
      |> Enum.find(fn {command_name, aliases} ->
        IO.inspect(command_name)
        IO.inspect(aliases)

        Enum.find(aliases, fn al ->
          IO.inspect(al)
          al == command
        end)
      end)
      |> elem(0)

    case params do
      nil -> cmd(command)
      params -> cmd(command, params)
    end
  end

  def cmd(:look) do
    room = current_room()
    description = RoomServer.get(room, :description)
    title = RoomServer.get(room, :title)
    exits = RoomServer.get(room, :exits)

    %{
      title: title,
      description: description,
      exits: exits
    }
  end

  def cmd(:look, name) do
    case RoomServer.get(current_room(), :points_of_interest)
         |> Enum.find(fn poi -> poi.name == name end) do
      nil ->
        %{
          type: "error",
          message: "No such point of interest or nothing interesting about it."
        }

      poi ->
        %{
          type: "poi",
          message: poi.description
        }
    end
  end

  def cmd(:touch, name) do
    with poi <-
           RoomServer.get(current_room(), :points_of_interest)
           |> Enum.find(fn poi -> poi.name == name end),
         {:touch, message} <- List.keyfind(poi.commands, :touch, 0) do
      %{
        type: "poi",
        message: message
      }
    else
      _error ->
        %{
          type: "error",
          message: "No such point of interest or nothing happens."
        }
    end
  end

  def cmd(:go, name) do
    case RoomServer.get(current_room(), :exits)
         |> Enum.find(fn exit -> exit.ref == name end) do
      nil ->
        IO.puts("There is no #{name} to go to.")

      exit ->
        case String.to_atom("room_#{exit.room}")
             |> Process.whereis() do
          nil -> RoomServer.start_link(DB.room(exit.room))
          pid -> pid
        end

        player = Process.whereis(:player)
        Character.set(player, :location, exit.room)

        cmd(:look)
    end
  end

  defp current_room() do
    player = Process.whereis(:player)
    room = String.to_atom("room_#{Character.get(player, :location)}")
    Process.whereis(room)
  end
end
