defmodule MudverseWeb.Admin.API.DescriptionController do
  use MudverseWeb, :controller

  alias Mudverse.Admin
  alias Mudverse.Admin.Description

  action_fallback MudverseWeb.FallbackController

  def index(conn, _params) do
    descriptions = Admin.list_descriptions()
    render(conn, "index.json", descriptions: descriptions)
  end

  def create(conn, %{"description" => description_params}) do
    with {:ok, %Description{} = description} <- Admin.create_description(description_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", admin_description_path(conn, :show, description))
      |> render("show.json", description: description)
    end
  end

  def show(conn, %{"id" => id}) do
    description = Admin.get_description!(id)
    render(conn, "show.json", description: description)
  end

  def update(conn, %{"id" => id, "description" => description_params}) do
    description = Admin.get_description!(id)

    with {:ok, %Description{} = description} <- Admin.update_description(description, description_params) do
      render(conn, "show.json", description: description)
    end
  end

  def delete(conn, %{"id" => id}) do
    description = Admin.get_description!(id)
    with {:ok, %Description{}} <- Admin.delete_description(description) do
      send_resp(conn, :no_content, "")
    end
  end
end
