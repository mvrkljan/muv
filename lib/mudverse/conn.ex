defmodule Mudverse.Conn do

  alias __MODULE__

  defstruct [
    command: nil,
    command_module: nil,
    response: nil
  ]

  def set_command(conn = %Conn{}, command) when is_binary(command) do
    Map.put(conn, :command, String.trim(command))
  end

  def set_command_module(conn = %Conn{}, command_module) do
    Map.put(conn, :command_module, command_module)
  end
end
