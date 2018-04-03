defmodule MudverseWeb.Admin.API.NameableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Nameable

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    nameables = Admin.list_nameables(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: nameables)
  end

  def create(conn, %{"nameable" => nameable_params}) do
    with {:ok, %Nameable{} = nameable} <- Admin.create_nameable(nameable_params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_nameable_path(conn, :show, nameable))
      |> render("show.json", data: nameable)
    end
  end

  def show(conn, %{"id" => id}) do
    nameable = Admin.get_nameable!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: nameable)
  end

  def update(conn, %{"data" => %{"id" => id}}) do
    nameable = Admin.get_nameable!(id, conn.assigns.current_tenant, [])

    with {:ok, %Nameable{} = nameable} <- Admin.update_nameable(nameable, %{}, conn.assigns.current_tenant) do
      render(conn, "show.json", data: nameable)
    end
  end

  def delete(conn, %{"id" => id}) do
    nameable = Admin.get_nameable!(id, conn.assigns.current_tenant, [])
    with {:ok, %Nameable{}} <- Admin.delete_nameable(nameable, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
