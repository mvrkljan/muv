defmodule MudverseWeb.Admin.API.RoomController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Room

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    view: MudverseWeb.RoomView

  def index(conn, _params) do
    rooms = Admin.list_rooms(conn.assigns.current_tenant)
    render(conn, "index.json", data: rooms)
  end

  def create(conn, %{"room" => room_params}) do
    with {:ok, %Room{} = room} <- Admin.create_room(room_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_room_path(conn, :show, room))
      |> render("show.json", room: room)
    end
  end

  def show(conn, %{"id" => id}) do
    room = Admin.get_room!(id)
    render(conn, "show.json", room: room)
  end

  def update(conn, %{"id" => id, "room" => room_params}) do
    room = Admin.get_room!(id)

    with {:ok, %Room{} = room} <- Admin.update_room(room, room_params) do
      render(conn, "show.json", room: room)
    end
  end

  def delete(conn, %{"id" => id}) do
    room = Admin.get_room!(id)
    with {:ok, %Room{}} <- Admin.delete_room(room) do
      send_resp(conn, :no_content, "")
    end
  end
end
