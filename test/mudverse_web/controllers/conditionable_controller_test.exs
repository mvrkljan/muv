defmodule MudverseWeb.ConditionableControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Conditionable

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:conditionable) do
    {:ok, conditionable} = Admin.create_conditionable(@create_attrs)
    conditionable
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all conditionables", %{conn: conn} do
      conn = get conn, conditionable_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create conditionable" do
    test "renders conditionable when data is valid", %{conn: conn} do
      conn = post conn, conditionable_path(conn, :create), conditionable: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, conditionable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, conditionable_path(conn, :create), conditionable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update conditionable" do
    setup [:create_conditionable]

    test "renders conditionable when data is valid", %{conn: conn, conditionable: %Conditionable{id: id} = conditionable} do
      conn = put conn, conditionable_path(conn, :update, conditionable), conditionable: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, conditionable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, conditionable: conditionable} do
      conn = put conn, conditionable_path(conn, :update, conditionable), conditionable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete conditionable" do
    setup [:create_conditionable]

    test "deletes chosen conditionable", %{conn: conn, conditionable: conditionable} do
      conn = delete conn, conditionable_path(conn, :delete, conditionable)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, conditionable_path(conn, :show, conditionable)
      end
    end
  end

  defp create_conditionable(_) do
    conditionable = fixture(:conditionable)
    {:ok, conditionable: conditionable}
  end
end
