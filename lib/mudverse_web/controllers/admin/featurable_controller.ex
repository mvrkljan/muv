defmodule MudverseWeb.Admin.API.FeaturableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Featurable

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(features),
    view: MudverseWeb.Admin.API.FeaturableView

  def index(conn, _params) do
    featurables = Admin.list_featurables(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: featurables)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    with {:ok, %Featurable{} = featurable} <- Admin.create_featurable(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_featurable_path(conn, :show, featurable))
      |> render("show.json", data: featurable)
    end
  end

  def show(conn, %{"id" => id}) do
    featurable = Admin.get_featurable!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: featurable)
  end

  def update(conn, %{"data" => %{"id" => id, "attributes" => params}}) do
    featurable = Admin.get_featurable!(id, conn.assigns.current_tenant, [])

    with {:ok, %Featurable{} = featurable} <- Admin.update_featurable(featurable, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: featurable)
    end
  end

  def delete(conn, %{"id" => id}) do
    featurable = Admin.get_featurable!(id, conn.assigns.current_tenant, [])
    with {:ok, %Featurable{}} <- Admin.delete_featurable(featurable, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
