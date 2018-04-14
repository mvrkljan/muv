defmodule MudverseWeb.ConditionSetControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.ConditionSet

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:condition_set) do
    {:ok, condition_set} = Admin.create_condition_set(@create_attrs)
    condition_set
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all condition_sets", %{conn: conn} do
      conn = get conn, condition_set_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create condition_set" do
    test "renders condition_set when data is valid", %{conn: conn} do
      conn = post conn, condition_set_path(conn, :create), condition_set: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, condition_set_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, condition_set_path(conn, :create), condition_set: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update condition_set" do
    setup [:create_condition_set]

    test "renders condition_set when data is valid", %{conn: conn, condition_set: %ConditionSet{id: id} = condition_set} do
      conn = put conn, condition_set_path(conn, :update, condition_set), condition_set: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, condition_set_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, condition_set: condition_set} do
      conn = put conn, condition_set_path(conn, :update, condition_set), condition_set: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete condition_set" do
    setup [:create_condition_set]

    test "deletes chosen condition_set", %{conn: conn, condition_set: condition_set} do
      conn = delete conn, condition_set_path(conn, :delete, condition_set)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, condition_set_path(conn, :show, condition_set)
      end
    end
  end

  defp create_condition_set(_) do
    condition_set = fixture(:condition_set)
    {:ok, condition_set: condition_set}
  end
end
