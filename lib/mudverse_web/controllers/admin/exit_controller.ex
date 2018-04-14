defmodule MudverseWeb.Admin.API.ExitController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Exit

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(conditionable describable featurable room),
    view: MudverseWeb.Admin.API.ExitView

  def index(conn, _params) do
    exits = Admin.list_exits(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: exits)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    room = Admin.get_room!(relation_params["room"]["data"]["id"], conn.assigns.current_tenant)
    params = Map.put(params, :room, room)
    with {:ok, %Exit{} = exit} <- Admin.create_exit(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_exit_path(conn, :show, exit))
      |> render("show.json", data: exit)
    end
  end

  def show(conn, %{"id" => id}) do
    exit = Admin.get_exit!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: exit)
  end

  def update(conn, %{"data" => %{"id" => id, "attributes" => params}}) do
    exit = Admin.get_exit!(id, conn.assigns.current_tenant, [])

    with {:ok, %Exit{} = exit} <- Admin.update_exit(exit, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: exit)
    end
  end

  def delete(conn, %{"id" => id}) do
    exit = Admin.get_exit!(id, conn.assigns.current_tenant, [])
    with {:ok, %Exit{}} <- Admin.delete_exit(exit, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
