defmodule MudverseWeb.ExitControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Exit

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:exit) do
    {:ok, exit} = Admin.create_exit(@create_attrs)
    exit
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all exits", %{conn: conn} do
      conn = get conn, exit_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create exit" do
    test "renders exit when data is valid", %{conn: conn} do
      conn = post conn, exit_path(conn, :create), exit: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, exit_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, exit_path(conn, :create), exit: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update exit" do
    setup [:create_exit]

    test "renders exit when data is valid", %{conn: conn, exit: %Exit{id: id} = exit} do
      conn = put conn, exit_path(conn, :update, exit), exit: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, exit_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, exit: exit} do
      conn = put conn, exit_path(conn, :update, exit), exit: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete exit" do
    setup [:create_exit]

    test "deletes chosen exit", %{conn: conn, exit: exit} do
      conn = delete conn, exit_path(conn, :delete, exit)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, exit_path(conn, :show, exit)
      end
    end
  end

  defp create_exit(_) do
    exit = fixture(:exit)
    {:ok, exit: exit}
  end
end
