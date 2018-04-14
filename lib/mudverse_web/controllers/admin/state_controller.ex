defmodule MudverseWeb.Admin.API.StateController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.State

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.StateView

  def index(conn, _params) do
    states = Admin.list_states(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: states)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    with {:ok, %State{} = state} <- Admin.create_state(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_state_path(conn, :show, state))
      |> render("show.json", data: state)
    end
  end

  def show(conn, %{"id" => id}) do
    state = Admin.get_state!(id, conn.assigns.current_tenant, [])
    render(conn, "show.json", data: state)
  end

  def update(conn, %{"id" => id, "data" => %{"attributes" => params, "relationships" => relation_params}}) do
    state = Admin.get_state!(id, conn.assigns.current_tenant, [])

    with {:ok, %State{} = state} <- Admin.update_state(state, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: state)
    end
  end

  def delete(conn, %{"id" => id}) do
    state = Admin.get_state!(id, conn.assigns.current_tenant, [])
    with {:ok, %State{}} <- Admin.delete_state(state, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
