defmodule MudverseWeb.Admin.API.NameController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Name

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    names = Admin.list_names(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: names)
  end

  def create(conn, %{"data" => %{"attributes" => name_params, "relationships" => relation_params}}) do
    nameable = Admin.get_nameable!( relation_params["nameable"]["data"]["id"], conn.assigns.current_tenant)
    name_params = Map.put(name_params, "nameable", nameable)
    with {:ok, %Name{} = name} <- Admin.create_name(name_params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_name_path(conn, :show, name))
      |> render("show.json", data: name)
    end
  end

  def show(conn, %{"id" => id}) do
    name = Admin.get_name!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: name)
  end

  def update(conn, %{"data" => %{"id" => id, "attributes" => name_params}}) do
    name = Admin.get_name!(id, conn.assigns.current_tenant, [])

    with {:ok, %Name{} = name} <- Admin.update_name(name, name_params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: name)
    end
  end

  def delete(conn, %{"id" => id}) do
    name = Admin.get_name!(id, conn.assigns.current_tenant, [])
    with {:ok, %Name{}} <- Admin.delete_name(name, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
