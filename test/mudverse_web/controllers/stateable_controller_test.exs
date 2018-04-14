defmodule MudverseWeb.StateableControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Stateable

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:stateable) do
    {:ok, stateable} = Admin.create_stateable(@create_attrs)
    stateable
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all stateables", %{conn: conn} do
      conn = get conn, stateable_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create stateable" do
    test "renders stateable when data is valid", %{conn: conn} do
      conn = post conn, stateable_path(conn, :create), stateable: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, stateable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, stateable_path(conn, :create), stateable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update stateable" do
    setup [:create_stateable]

    test "renders stateable when data is valid", %{conn: conn, stateable: %Stateable{id: id} = stateable} do
      conn = put conn, stateable_path(conn, :update, stateable), stateable: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, stateable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, stateable: stateable} do
      conn = put conn, stateable_path(conn, :update, stateable), stateable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete stateable" do
    setup [:create_stateable]

    test "deletes chosen stateable", %{conn: conn, stateable: stateable} do
      conn = delete conn, stateable_path(conn, :delete, stateable)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, stateable_path(conn, :show, stateable)
      end
    end
  end

  defp create_stateable(_) do
    stateable = fixture(:stateable)
    {:ok, stateable: stateable}
  end
end
