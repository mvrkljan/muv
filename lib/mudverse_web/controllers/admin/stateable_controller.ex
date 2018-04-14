defmodule MudverseWeb.Admin.API.StateableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Stateable

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.StateableView

  def index(conn, _params) do
    stateables = Admin.list_stateables(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include, [])
    render(conn, "index.json", data: stateables)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    with {:ok, %Stateable{} = stateable} <- Admin.create_stateable(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_stateable_path(conn, :show, stateable))
      |> render("show.json", data: stateable)
    end
  end

  def show(conn, %{"id" => id}) do
    stateable = Admin.get_stateable!(id, conn.assigns.current_tenant, [])
    render(conn, "show.json", data: stateable)
  end

  def update(conn, %{"id" => id, "data" => %{"attributes" => params, "relationships" => relation_params}}) do
    stateable = Admin.get_stateable!(id, conn.assigns.current_tenant, [])

    with {:ok, %Stateable{} = stateable} <- Admin.update_stateable(stateable, params) do
      render(conn, "show.json", data: stateable)
    end
  end

  def delete(conn, %{"id" => id}) do
    stateable = Admin.get_stateable!(id, conn.assigns.current_tenant, [])
    with {:ok, %Stateable{}} <- Admin.delete_stateable(stateable, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
