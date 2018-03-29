defmodule MudverseWeb.Admin.API.NameableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Nameable

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    nameables = Admin.list_nameables()
    render(conn, "index.json", nameables: nameables)
  end

  def create(conn, %{"nameable" => nameable_params}) do
    with {:ok, %Nameable{} = nameable} <- Admin.create_nameable(nameable_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_nameable_path(conn, :show, nameable))
      |> render("show.json", nameable: nameable)
    end
  end

  def show(conn, %{"id" => id}) do
    nameable = Admin.get_nameable!(id)
    render(conn, "show.json", nameable: nameable)
  end

  def update(conn, %{"id" => id, "nameable" => nameable_params}) do
    nameable = Admin.get_nameable!(id)

    with {:ok, %Nameable{} = nameable} <- Admin.update_nameable(nameable, nameable_params) do
      render(conn, "show.json", nameable: nameable)
    end
  end

  def delete(conn, %{"id" => id}) do
    nameable = Admin.get_nameable!(id)
    with {:ok, %Nameable{}} <- Admin.delete_nameable(nameable) do
      send_resp(conn, :no_content, "")
    end
  end
end
