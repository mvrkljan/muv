defmodule Mudverse.AdminTest do
  use Mudverse.DataCase

  alias Mudverse.Admin

  describe "rooms" do
    alias Mudverse.Admin.Room

    @valid_attrs %{reference: "some reference"}
    @update_attrs %{reference: "some updated reference"}
    @invalid_attrs %{reference: nil}

    def room_fixture(attrs \\ %{}) do
      {:ok, room} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_room()

      room
    end

    test "list_rooms/0 returns all rooms" do
      room = room_fixture()
      assert Admin.list_rooms() == [room]
    end

    test "get_room!/1 returns the room with given id" do
      room = room_fixture()
      assert Admin.get_room!(room.id) == room
    end

    test "create_room/1 with valid data creates a room" do
      assert {:ok, %Room{} = room} = Admin.create_room(@valid_attrs)
      assert room.reference == "some reference"
    end

    test "create_room/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_room(@invalid_attrs)
    end

    test "update_room/2 with valid data updates the room" do
      room = room_fixture()
      assert {:ok, room} = Admin.update_room(room, @update_attrs)
      assert %Room{} = room
      assert room.reference == "some updated reference"
    end

    test "update_room/2 with invalid data returns error changeset" do
      room = room_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_room(room, @invalid_attrs)
      assert room == Admin.get_room!(room.id)
    end

    test "delete_room/1 deletes the room" do
      room = room_fixture()
      assert {:ok, %Room{}} = Admin.delete_room(room)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_room!(room.id) end
    end

    test "change_room/1 returns a room changeset" do
      room = room_fixture()
      assert %Ecto.Changeset{} = Admin.change_room(room)
    end
  end

  describe "descriptions" do
    alias Mudverse.Admin.Description

    @valid_attrs %{body: %{}}
    @update_attrs %{body: %{}}
    @invalid_attrs %{body: nil}

    def description_fixture(attrs \\ %{}) do
      {:ok, description} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_description()

      description
    end

    test "list_descriptions/0 returns all descriptions" do
      description = description_fixture()
      assert Admin.list_descriptions() == [description]
    end

    test "get_description!/1 returns the description with given id" do
      description = description_fixture()
      assert Admin.get_description!(description.id) == description
    end

    test "create_description/1 with valid data creates a description" do
      assert {:ok, %Description{} = description} = Admin.create_description(@valid_attrs)
      assert description.body == %{}
    end

    test "create_description/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_description(@invalid_attrs)
    end

    test "update_description/2 with valid data updates the description" do
      description = description_fixture()
      assert {:ok, description} = Admin.update_description(description, @update_attrs)
      assert %Description{} = description
      assert description.body == %{}
    end

    test "update_description/2 with invalid data returns error changeset" do
      description = description_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_description(description, @invalid_attrs)
      assert description == Admin.get_description!(description.id)
    end

    test "delete_description/1 deletes the description" do
      description = description_fixture()
      assert {:ok, %Description{}} = Admin.delete_description(description)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_description!(description.id) end
    end

    test "change_description/1 returns a description changeset" do
      description = description_fixture()
      assert %Ecto.Changeset{} = Admin.change_description(description)
    end
  end
end
