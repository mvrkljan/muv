defmodule MudverseWeb.Admin.API.RoomController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Room

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(nameable describable),
    view: MudverseWeb.Admin.API.RoomView

  def index(conn, _params) do
    IO.inspect conn
    rooms =
      Admin.list_rooms(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: rooms)
  end

  def create(conn, %{"room" => room_params}) do
    with {:ok, %Room{} = room} <- Admin.create_room(room_params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_room_path(conn, :show, room))
      |> render("show.json", room: room)
    end
  end

  def show(conn, %{"id" => id}) do
    room = Admin.get_room!(id, conn.assigns.current_tenant)
    render(conn, "show.json", room: room)
  end

  def update(conn, %{"id" => id, "room" => room_params}) do
    room = Admin.get_room!(id, conn.assigns.current_tenant)

    with {:ok, %Room{} = room} <- Admin.update_room(room, room_params, conn.assigns.current_tenant) do
      render(conn, "show.json", room: room)
    end
  end

  def delete(conn, %{"id" => id}) do
    room = Admin.get_room!(id, conn.assigns.current_tenant)
    with {:ok, %Room{}} <- Admin.delete_room(room, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
