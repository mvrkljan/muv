defmodule MudverseWeb.Admin.API.ConditionStateController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.ConditionState

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.ConditionStateView

  def index(conn, _params) do
    condition_states = Admin.list_condition_states(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: condition_states)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    if relation_params["condition-set"]["data"]["id"] do
      parent_condition_set = Admin.get_condition_set!(relation_params["condition-set"]["data"]["id"], conn.assigns.current_tenant)
      params = Map.put(params, "condition_set", parent_condition_set)
    end
    with {:ok, %ConditionState{} = condition_state} <- Admin.create_condition_state(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_condition_state_path(conn, :show, condition_state))
      |> render("show.json", data: condition_state)
    end
  end

  def show(conn, %{"id" => id}) do
    condition_state = Admin.get_condition_state!(id, conn.assigns.current_tenant)
    render(conn, "show.json", data: condition_state)
  end

  def update(conn, %{"data" => %{"id" => id, "attributes" => params}}) do
    condition_state = Admin.get_condition_state!(id, conn.assigns.current_tenant)

    with {:ok, %ConditionState{} = condition_state} <- Admin.update_condition_state(condition_state, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: condition_state)
    end
  end

  def delete(conn, %{"id" => id}) do
    condition_state = Admin.get_condition_state!(id, conn.assigns.current_tenant)
    with {:ok, %ConditionState{}} <- Admin.delete_condition_state(condition_state, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
