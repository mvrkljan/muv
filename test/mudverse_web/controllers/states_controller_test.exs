defmodule MudverseWeb.StatesControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.States

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:states) do
    {:ok, states} = Admin.create_states(@create_attrs)
    states
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all states", %{conn: conn} do
      conn = get conn, states_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create states" do
    test "renders states when data is valid", %{conn: conn} do
      conn = post conn, states_path(conn, :create), states: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, states_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, states_path(conn, :create), states: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update states" do
    setup [:create_states]

    test "renders states when data is valid", %{conn: conn, states: %States{id: id} = states} do
      conn = put conn, states_path(conn, :update, states), states: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, states_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, states: states} do
      conn = put conn, states_path(conn, :update, states), states: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete states" do
    setup [:create_states]

    test "deletes chosen states", %{conn: conn, states: states} do
      conn = delete conn, states_path(conn, :delete, states)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, states_path(conn, :show, states)
      end
    end
  end

  defp create_states(_) do
    states = fixture(:states)
    {:ok, states: states}
  end
end
