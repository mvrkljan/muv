defmodule MudverseWeb.Admin.API.DescribableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Describable

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(descriptions),
    view: MudverseWeb.Admin.API.DescribableView

  def index(conn, _params) do
    describables = Admin.list_describables(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: describables)
  end

  def create(conn, %{"describable" => describable_params}) do
    with {:ok, %Describable{} = describable} <- Admin.create_describable(describable_params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_describable_path(conn, :show, describable))
      |> render("show.json", data: describable)
    end
  end

  def show(conn, %{"id" => id}) do
    describable = Admin.get_describable!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: describable)
  end

  def update(conn, %{"data" => %{"id" => id}}) do
    describable = Admin.get_describable!(id, conn.assigns.current_tenant, [])

    with {:ok, %Describable{} = describable} <- Admin.update_describable(describable, %{}, conn.assigns.current_tenant) do
      render(conn, "show.json", data: describable)
    end
  end

  def delete(conn, %{"id" => id}) do
    describable = Admin.get_describable!(id, conn.assigns.current_tenant, [])
    with {:ok, %Describable{}} <- Admin.delete_describable(describable, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
