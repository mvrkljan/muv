defmodule MudverseWeb.Admin.API.FeatureController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Feature

  action_fallback MudverseWeb.FallbackController

  plug JSONAPI.QueryParser,
    filter: ~w(name),
    sort: ~w(name title inserted_at),
    include: ~w(conditionable describable featurable nameable),
    view: MudverseWeb.Admin.API.FeatureView

  def index(conn, _params) do
    features = Admin.list_features(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: features)
  end

  def create(conn, %{"data" => %{"attributes" => params, "relationships" => relation_params}}) do
    with {:ok, %Feature{} = feature} <- Admin.create_feature(params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_feature_path(conn, :show, feature))
      |> render("show.json", data: feature)
    end
  end

  def show(conn, %{"id" => id}) do
    feature = Admin.get_feature!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: feature)
  end

  def update(conn, %{"id" => id, "feature" => params}) do
    feature = Admin.get_feature!(id, conn.assigns.current_tenant, [])

    with {:ok, %Feature{} = feature} <- Admin.update_feature(feature, params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: feature)
    end
  end

  def delete(conn, %{"id" => id}) do
    feature = Admin.get_feature!(id, conn.assigns.current_tenant, [])
    with {:ok, %Feature{}} <- Admin.delete_feature(feature, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
