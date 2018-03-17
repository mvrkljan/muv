defmodule Mudverse.Commands.Look do

  @regex ~r/^(look|l)(\s(?<target>[\w,\.\s]+))?$/

  @exit_process_queue [:features]
  @feature_process_queue [:features]
  @room_process_queue [:exits, :features]

  def match?(command), do: Regex.match?(@regex, command)

  def parse(command), do: Regex.named_captures(@regex, command)

  def process(%{"target" => target}, states) do
    case target do
      "" -> process_base(states)
      target ->
        target
        |> String.split(".", trim: true)
        |> process_targets(states)
    end

  end

  defp process_base(%{room: room}), do: room

  defp process_targets(targets, %{room: room}), do: process_targets(targets, room, @room_process_queue)

  defp process_targets([segment | targets], struct, [:exits | process_queue]) do
    case find_by_name(struct.exits, segment) do
      nil -> process_targets([segment | targets], struct, process_queue)
      {:error, reason} -> {:error, reason}
      exit -> case targets do
        [] -> exit
        targets -> process_targets(targets, exit, @exit_process_queue)
      end
    end
  end

  defp process_targets([segment | targets], struct, [:features]) do
    # TODO Handle Ecto.Association.NotLoaded?
    case find_by_name(struct.features, segment) do
      nil -> {:error, :invalid_target}
      {:error, reason} -> {:error, reason}
      feature -> case targets do
        [] -> feature
        targets -> process_targets(targets, feature, @feature_process_queue)
      end
    end
  end

  defp find_by_name(structs, input) do
    # TODO Take contains? into consideration
    IO.inspect structs
    IO.inspect input
    struct =
      structs
        |> Enum.map(fn struct ->
          jaro = Enum.map(struct.names, &(String.jaro_distance(&1.text, input)))
          |> Enum.sort(&>=/2)
          |> List.first()
          {struct, jaro}
        end)
        |> Enum.sort(fn {_, d1}, {_, d2} -> d1 >= d2 end)
        |> List.first()

    case struct do
      nil -> nil
      {_struct, 0.0} -> nil
      {struct, jaro} when jaro >= 0.5 -> struct
      _struct -> {:error, :jaro}
    end
  end
end
