defmodule MudverseWeb.ConditionStateControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.ConditionState

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:condition_state) do
    {:ok, condition_state} = Admin.create_condition_state(@create_attrs)
    condition_state
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all condition_states", %{conn: conn} do
      conn = get conn, condition_state_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create condition_state" do
    test "renders condition_state when data is valid", %{conn: conn} do
      conn = post conn, condition_state_path(conn, :create), condition_state: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, condition_state_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, condition_state_path(conn, :create), condition_state: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update condition_state" do
    setup [:create_condition_state]

    test "renders condition_state when data is valid", %{conn: conn, condition_state: %ConditionState{id: id} = condition_state} do
      conn = put conn, condition_state_path(conn, :update, condition_state), condition_state: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, condition_state_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, condition_state: condition_state} do
      conn = put conn, condition_state_path(conn, :update, condition_state), condition_state: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete condition_state" do
    setup [:create_condition_state]

    test "deletes chosen condition_state", %{conn: conn, condition_state: condition_state} do
      conn = delete conn, condition_state_path(conn, :delete, condition_state)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, condition_state_path(conn, :show, condition_state)
      end
    end
  end

  defp create_condition_state(_) do
    condition_state = fixture(:condition_state)
    {:ok, condition_state: condition_state}
  end
end
