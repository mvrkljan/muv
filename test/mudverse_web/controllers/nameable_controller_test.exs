defmodule MudverseWeb.NameableControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Nameable

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:nameable) do
    {:ok, nameable} = Admin.create_nameable(@create_attrs)
    nameable
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all nameables", %{conn: conn} do
      conn = get conn, nameable_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create nameable" do
    test "renders nameable when data is valid", %{conn: conn} do
      conn = post conn, nameable_path(conn, :create), nameable: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, nameable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, nameable_path(conn, :create), nameable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update nameable" do
    setup [:create_nameable]

    test "renders nameable when data is valid", %{conn: conn, nameable: %Nameable{id: id} = nameable} do
      conn = put conn, nameable_path(conn, :update, nameable), nameable: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, nameable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, nameable: nameable} do
      conn = put conn, nameable_path(conn, :update, nameable), nameable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete nameable" do
    setup [:create_nameable]

    test "deletes chosen nameable", %{conn: conn, nameable: nameable} do
      conn = delete conn, nameable_path(conn, :delete, nameable)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, nameable_path(conn, :show, nameable)
      end
    end
  end

  defp create_nameable(_) do
    nameable = fixture(:nameable)
    {:ok, nameable: nameable}
  end
end
