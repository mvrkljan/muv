defmodule Mudverse.Commands.CommandProcessor do

  alias Mudverse.Rooms.{Exit, Feature, Room}

  @command_modules [
    Mudverse.Commands.Look,
    Mudverse.Commands.Say
  ]

  def process(conn = %Mudverse.Conn{command_module: nil}, states) do
      conn
      |> set_command_module()
      |> process(states)
  end

  def process(conn, states) do
    conn.command
    |> conn.command_module.parse()
    |> conn.command_module.process(states)
    |> prepare_response()
  end

  def set_command_module(conn = %Mudverse.Conn{}) do
    Mudverse.Conn.set_command_module(
      conn,
      Enum.find(@command_modules, &(&1.match?(conn.command)))
    )
  end

  def prepare_response(%Room{} = room) do
    %{
      "type" => "room",
      "data" => %{
        "names" => Enum.map(room.names, &(%{"text" => &1.text})),
        "descriptions" => prepare_room_descriptions(room),
        "exits" => Enum.map(room.exits, &(%{"name" => List.first(&1.names).text})),
        "features" => Enum.map(room.features, &(%{
          "id" => &1.id,
          "name" => List.first(&1.names).text
        }))
      }
    }
  end

  def prepare_response(%Feature{} = feature) do
    %{
      "type" => "feature",
      "data" => %{
        "names" => Enum.map(feature.names, &(%{"text" => &1.text})),
        "descriptions" => Enum.map(feature.descriptions, &(%{"body" => &1.body})),
        "features" => Enum.map(feature.features, &(%{
          "id" => &1.id,
          "name" => List.first(&1.names).text
        }))
      }
    }
  end

  def prepare_response(%Exit{} = exit) do
    %{
      "type" => "exit",
      "data" => %{
        "names" => Enum.map(exit.names, &(%{"text" => &1.text})),
        "descriptions" => Enum.map(exit.descriptions, &(%{"body" => &1.body})),
        "features" => Enum.map(exit.features, &(%{
          "id" => &1.id,
          "name" => List.first(&1.names).text
        }))
      }
    }
  end

  def prepare_response({:say, message}) do
    %{
      "type" => "say",
      "prefix" => "You say:",
      "message" => message
    }
  end

  def prepare_response({:error, :invalid_target}) do
    %{
      "type" => "error",
      "message" => "Invalid target"
    }
  end

  def prepare_response({:error, reason}) when is_atom(reason) do
    %{
      "type" => "error",
      "message" => Atom.to_string(reason)
    }
  end

  def prepare_response({:error, reason}) do
    %{
      "type" => "error",
      "message" => reason
    }
  end

  defp prepare_room_descriptions(room) do
    room.descriptions
#    |> Enum.filter(fn description ->
#        case description.condition_sets do
#          [] -> true
#
#          condition_sets ->
#            active_state_ids =
#              room.states
#              |> Enum.filter(&(&1.active?))
#              |> Enum.map(&(&1.id))
#            satisfied_count =
#              conditions
#              |> Enum.filter(&(Enum.member?(active_state_ids, &1.conditioning_state.state_id)))
#              |> Enum.count()
#            Enum.count(condition_set) == satisfied_count
#        end
#      end)
      |> Enum.map(&(%{"body" => &1.body}))
  end
end
