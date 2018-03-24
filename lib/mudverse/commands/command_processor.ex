defmodule Mudverse.Commands.CommandProcessor do

  alias Mudverse.Rooms.{Exit, Feature, Room}

  @command_modules [
    Mudverse.Commands.Look,
    Mudverse.Commands.Say
  ]

  def process(command, states) do
      command = String.trim(command)
      @command_modules
      |> Enum.find(fn command_module -> command_module.match?(command) end)
      |> process(command, states)
  end

  def process(nil, command, _states) do
    prepare_response({:error, "Unknown command #{command}"})
  end

  def process(command_module, command, states) do
    command
    |> command_module.parse()
    |> command_module.process(states)
    |> prepare_response()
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
    |> Enum.filter(fn description ->
        case description.conditions do
          [] -> true

          conditions ->
            active_state_ids =
              room.states
              |> Enum.filter(&(&1.active?))
              |> Enum.map(&(&1.id))
            satisfied_count =
              conditions
              |> Enum.filter(&(Enum.member?(active_state_ids, &1.conditioning_state.state_id)))
              |> Enum.count()
            Enum.count(conditions) == satisfied_count
        end
      end)
      |> Enum.map(&(%{"body" => &1.body}))
  end
end
