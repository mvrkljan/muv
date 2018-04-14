defmodule MudverseWeb.Admin.API.ConditionSetController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.ConditionSet

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.ConditionSetView

  def index(conn, _params) do
    condition_sets = Admin.list_condition_sets(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: condition_sets)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    if relation_params["conditionable"]["data"]["id"] do
      conditionable = Admin.get_conditionable!(relation_params["conditionable"]["data"]["id"], conn.assigns.current_tenant)
      params = Map.put(params, "conditionable", conditionable)
    end
    if relation_params["condition-set"]["data"]["id"] do
      parent_condition_set = Admin.get_condition_set!(relation_params["condition-set"]["data"]["id"], conn.assigns.current_tenant)
      params = Map.put(params, "condition_set", parent_condition_set)
    end
    with {:ok, %ConditionSet{} = condition_set} <- Admin.create_condition_set(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_condition_set_path(conn, :show, condition_set))
      |> render("show.json", data: condition_set)
    end
  end

  def show(conn, %{"id" => id}) do
    condition_set = Admin.get_condition_set!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: condition_set)
  end

  def update(conn,  %{"data" => %{"id" => id, "attributes" => params}}) do
    condition_set = Admin.get_condition_set!(id, conn.assigns.current_tenant, [])

    with {:ok, %ConditionSet{} = condition_set} <- Admin.update_condition_set(condition_set, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: condition_set)
    end
  end

  def delete(conn, %{"id" => id}) do
    condition_set = Admin.get_condition_set!(id, conn.assigns.current_tenant, [])
    with {:ok, %ConditionSet{}} <- Admin.delete_condition_set(condition_set, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
