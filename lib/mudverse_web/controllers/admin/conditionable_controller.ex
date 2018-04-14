defmodule MudverseWeb.Admin.API.ConditionableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Conditionable

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.ConditionableView

  def index(conn, _params) do
    conditionables = Admin.list_conditionables(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: conditionables)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    with {:ok, %Conditionable{} = conditionable} <- Admin.create_conditionable(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_conditionable_path(conn, :show, conditionable))
      |> render("show.json", data: conditionable)
    end
  end

  def show(conn, %{"id" => id}) do
    conditionable = Admin.get_conditionable!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: conditionable)
  end

  def update(conn, %{"id" => id, "data" => %{"attributes" => params, "relationships" => relation_params}}) do
    conditionable = Admin.get_conditionable!(id, conn.assigns.current_tenant, [])

    with {:ok, %Conditionable{} = conditionable} <- Admin.update_conditionable(conditionable, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: conditionable)
    end
  end

  def delete(conn, %{"id" => id}) do
    conditionable = Admin.get_conditionable!(id, conn.assigns.current_tenant, [])
    with {:ok, %Conditionable{}} <- Admin.delete_conditionable(conditionable, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
