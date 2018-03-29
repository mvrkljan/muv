defmodule MudverseWeb.Admin.API.NameController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Name

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    names = Admin.list_names()
    render(conn, "index.json", names: names)
  end

  def create(conn, %{"name" => name_params}) do
    with {:ok, %Name{} = name} <- Admin.create_name(name_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_name_path(conn, :show, name))
      |> render("show.json", name: name)
    end
  end

  def show(conn, %{"id" => id}) do
    name = Admin.get_name!(id)
    render(conn, "show.json", name: name)
  end

  def update(conn, %{"id" => id, "name" => name_params}) do
    name = Admin.get_name!(id)

    with {:ok, %Name{} = name} <- Admin.update_name(name, name_params) do
      render(conn, "show.json", name: name)
    end
  end

  def delete(conn, %{"id" => id}) do
    name = Admin.get_name!(id)
    with {:ok, %Name{}} <- Admin.delete_name(name) do
      send_resp(conn, :no_content, "")
    end
  end
end
