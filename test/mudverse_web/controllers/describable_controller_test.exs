defmodule MudverseWeb.DescribableControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Describable

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:describable) do
    {:ok, describable} = Admin.create_describable(@create_attrs)
    describable
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all describables", %{conn: conn} do
      conn = get conn, describable_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create describable" do
    test "renders describable when data is valid", %{conn: conn} do
      conn = post conn, describable_path(conn, :create), describable: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, describable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, describable_path(conn, :create), describable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update describable" do
    setup [:create_describable]

    test "renders describable when data is valid", %{conn: conn, describable: %Describable{id: id} = describable} do
      conn = put conn, describable_path(conn, :update, describable), describable: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, describable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, describable: describable} do
      conn = put conn, describable_path(conn, :update, describable), describable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete describable" do
    setup [:create_describable]

    test "deletes chosen describable", %{conn: conn, describable: describable} do
      conn = delete conn, describable_path(conn, :delete, describable)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, describable_path(conn, :show, describable)
      end
    end
  end

  defp create_describable(_) do
    describable = fixture(:describable)
    {:ok, describable: describable}
  end
end
