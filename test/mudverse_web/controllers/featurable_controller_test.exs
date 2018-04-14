defmodule MudverseWeb.FeaturableControllerTest do
  use MudverseWeb.ConnCase

  alias Mudverse.Admin
  alias Mudverse.Admin.Featurable

  @create_attrs %{}
  @update_attrs %{}
  @invalid_attrs %{}

  def fixture(:featurable) do
    {:ok, featurable} = Admin.create_featurable(@create_attrs)
    featurable
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all featurables", %{conn: conn} do
      conn = get conn, featurable_path(conn, :index)
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create featurable" do
    test "renders featurable when data is valid", %{conn: conn} do
      conn = post conn, featurable_path(conn, :create), featurable: @create_attrs
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get conn, featurable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post conn, featurable_path(conn, :create), featurable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update featurable" do
    setup [:create_featurable]

    test "renders featurable when data is valid", %{conn: conn, featurable: %Featurable{id: id} = featurable} do
      conn = put conn, featurable_path(conn, :update, featurable), featurable: @update_attrs
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get conn, featurable_path(conn, :show, id)
      assert json_response(conn, 200)["data"] == %{
        "id" => id}
    end

    test "renders errors when data is invalid", %{conn: conn, featurable: featurable} do
      conn = put conn, featurable_path(conn, :update, featurable), featurable: @invalid_attrs
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete featurable" do
    setup [:create_featurable]

    test "deletes chosen featurable", %{conn: conn, featurable: featurable} do
      conn = delete conn, featurable_path(conn, :delete, featurable)
      assert response(conn, 204)
      assert_error_sent 404, fn ->
        get conn, featurable_path(conn, :show, featurable)
      end
    end
  end

  defp create_featurable(_) do
    featurable = fixture(:featurable)
    {:ok, featurable: featurable}
  end
end
