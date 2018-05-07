defmodule MudverseWeb.Admin.API.DescriptionController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Rooms.Description

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    descriptions = Admin.list_descriptions(conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "index.json", data: descriptions)
  end

  def create(conn, %{"data" => %{"attributes" => description_params, "relationships" => relation_params}}) do
    describable = Admin.get_describable!(relation_params["describable"]["data"]["id"], conn.assigns.current_tenant)
    description_params = Map.put(description_params, "describable", describable)
    with {:ok, %Description{} = description} <- Admin.create_description(description_params, conn.assigns.current_tenant) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_description_path(conn, :show, description))
      |> render("show.json", data: description)
    end
  end

  def show(conn, %{"id" => id}) do
    description = Admin.get_description!(id, conn.assigns.current_tenant, conn.assigns.jsonapi_query.include)
    render(conn, "show.json", data: description)
  end

  def update(conn, %{"data" => %{"id" => id, "attributes" => description_params}}) do
    description = Admin.get_description!(id, conn.assigns.current_tenant, [])
    with {:ok, %Description{} = description} <- Admin.update_description(description, description_params, conn.assigns.current_tenant) do
      render(conn, "show.json", data: description)
    end
  end

  def delete(conn, %{"id" => id}) do
    description = Admin.get_description!(id, conn.assigns.current_tenant, [])
    with {:ok, %Description{}} <- Admin.delete_description(description, conn.assigns.current_tenant) do
      send_resp(conn, :no_content, "")
    end
  end
end
