defmodule MudverseWeb.RoomChannel do
  use MudverseWeb, :channel

  def join("room:lobby", payload, socket) do
    if authorized?(payload) do
      {:ok, socket}
    else
      {:error, %{reason: "unauthorized"}}
    end
  end

  def join("room:1", payload, socket) do
    {:ok, socket}
  end

  # Channels can be used in a request/response fashion
  # by sending replies to requests from the client
  def handle_in("ping", payload, socket) do
    {:reply, {:ok, payload}, socket}
  end

  # It is also common to receive messages from the client and
  # broadcast to everyone in the current topic (room:lobby).
  def handle_in("shout", payload, socket) do
    broadcast socket, "shout", payload
    {:noreply, socket}
  end

  def handle_in("command", %{"command" => "look"}, socket) do
    response = Mudverse.cmd(:look)
    {:reply, {:ok, %{response: response}}, socket}
  end

  def handle_in("command", %{"command" => "go " <> exit}, socket) do
    response = Mudverse.cmd(:go, exit)
    {:reply, {:ok, %{response: response}}, socket}
  end

  # Add authorization logic here as required.
  defp authorized?(_payload) do
    true
  end
end
