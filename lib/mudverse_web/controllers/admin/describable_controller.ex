defmodule MudverseWeb.Admin.API.DescribableController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Describable

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    describables = Admin.list_describables()
    render(conn, "index.json", describables: describables)
  end

  def create(conn, %{"describable" => describable_params}) do
    with {:ok, %Describable{} = describable} <- Admin.create_describable(describable_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_describable_path(conn, :show, describable))
      |> render("show.json", describable: describable)
    end
  end

  def show(conn, %{"id" => id}) do
    describable = Admin.get_describable!(id)
    render(conn, "show.json", describable: describable)
  end

  def update(conn, %{"id" => id, "describable" => describable_params}) do
    describable = Admin.get_describable!(id)

    with {:ok, %Describable{} = describable} <- Admin.update_describable(describable, describable_params) do
      render(conn, "show.json", describable: describable)
    end
  end

  def delete(conn, %{"id" => id}) do
    describable = Admin.get_describable!(id)
    with {:ok, %Describable{}} <- Admin.delete_describable(describable) do
      send_resp(conn, :no_content, "")
    end
  end
end
