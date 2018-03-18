defmodule Mudverse.Commands.Say do

  @regex ~r/^(say|s)\s+\"?(?<message>.+?)(?<punctuation>[\.\,\!\?]?)\s*\"?$/

  def match?(command), do: Regex.match?(@regex, command)

  def parse(command), do: Regex.named_captures(@regex, command)

  def process(%{"message" => message, "punctuation" => punctuation}, _states) do
    punctuation =
      case punctuation do
        "" -> "."
        punctuation -> punctuation
      end
    {:say, String.capitalize(message <> punctuation)}
  end
end
