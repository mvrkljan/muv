defmodule Mudverse.RoomsTest do
  use Mudverse.DataCase

  alias Mudverse.Rooms

  describe "rooms" do
    alias Mudverse.Rooms.Room

    @valid_attrs %{default_description: "some default_description", default_title: "some default_title", reference: "some reference"}
    @update_attrs %{default_description: "some updated default_description", default_title: "some updated default_title", reference: "some updated reference"}
    @invalid_attrs %{default_description: nil, default_title: nil, reference: nil}

    def room_fixture(attrs \\ %{}) do
      {:ok, room} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room()

      room
    end

    test "list_rooms/0 returns all rooms" do
      room = room_fixture()
      assert Rooms.list_rooms() == [room]
    end

    test "get_room!/1 returns the room with given id" do
      room = room_fixture()
      assert Rooms.get_room!(room.id) == room
    end

    test "create_room/1 with valid data creates a room" do
      assert {:ok, %Room{} = room} = Rooms.create_room(@valid_attrs)
      assert room.default_description == "some default_description"
      assert room.default_title == "some default_title"
      assert room.reference == "some reference"
    end

    test "create_room/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room(@invalid_attrs)
    end

    test "update_room/2 with valid data updates the room" do
      room = room_fixture()
      assert {:ok, room} = Rooms.update_room(room, @update_attrs)
      assert %Room{} = room
      assert room.default_description == "some updated default_description"
      assert room.default_title == "some updated default_title"
      assert room.reference == "some updated reference"
    end

    test "update_room/2 with invalid data returns error changeset" do
      room = room_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room(room, @invalid_attrs)
      assert room == Rooms.get_room!(room.id)
    end

    test "delete_room/1 deletes the room" do
      room = room_fixture()
      assert {:ok, %Room{}} = Rooms.delete_room(room)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room!(room.id) end
    end

    test "change_room/1 returns a room changeset" do
      room = room_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room(room)
    end
  end

  describe "names" do
    alias Mudverse.Rooms.Name

    @valid_attrs %{body: "some body"}
    @update_attrs %{body: "some updated body"}
    @invalid_attrs %{body: nil}

    def name_fixture(attrs \\ %{}) do
      {:ok, name} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_name()

      name
    end

    test "list_names/0 returns all names" do
      name = name_fixture()
      assert Rooms.list_names() == [name]
    end

    test "get_name!/1 returns the name with given id" do
      name = name_fixture()
      assert Rooms.get_name!(name.id) == name
    end

    test "create_name/1 with valid data creates a name" do
      assert {:ok, %Name{} = name} = Rooms.create_name(@valid_attrs)
      assert name.body == "some body"
    end

    test "create_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_name(@invalid_attrs)
    end

    test "update_name/2 with valid data updates the name" do
      name = name_fixture()
      assert {:ok, name} = Rooms.update_name(name, @update_attrs)
      assert %Name{} = name
      assert name.body == "some updated body"
    end

    test "update_name/2 with invalid data returns error changeset" do
      name = name_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_name(name, @invalid_attrs)
      assert name == Rooms.get_name!(name.id)
    end

    test "delete_name/1 deletes the name" do
      name = name_fixture()
      assert {:ok, %Name{}} = Rooms.delete_name(name)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_name!(name.id) end
    end

    test "change_name/1 returns a name changeset" do
      name = name_fixture()
      assert %Ecto.Changeset{} = Rooms.change_name(name)
    end
  end

  describe "descriptions" do
    alias Mudverse.Rooms.Description

    @valid_attrs %{body: "some body"}
    @update_attrs %{body: "some updated body"}
    @invalid_attrs %{body: nil}

    def description_fixture(attrs \\ %{}) do
      {:ok, description} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_description()

      description
    end

    test "list_descriptions/0 returns all descriptions" do
      description = description_fixture()
      assert Rooms.list_descriptions() == [description]
    end

    test "get_description!/1 returns the description with given id" do
      description = description_fixture()
      assert Rooms.get_description!(description.id) == description
    end

    test "create_description/1 with valid data creates a description" do
      assert {:ok, %Description{} = description} = Rooms.create_description(@valid_attrs)
      assert description.body == "some body"
    end

    test "create_description/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_description(@invalid_attrs)
    end

    test "update_description/2 with valid data updates the description" do
      description = description_fixture()
      assert {:ok, description} = Rooms.update_description(description, @update_attrs)
      assert %Description{} = description
      assert description.body == "some updated body"
    end

    test "update_description/2 with invalid data returns error changeset" do
      description = description_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_description(description, @invalid_attrs)
      assert description == Rooms.get_description!(description.id)
    end

    test "delete_description/1 deletes the description" do
      description = description_fixture()
      assert {:ok, %Description{}} = Rooms.delete_description(description)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_description!(description.id) end
    end

    test "change_description/1 returns a description changeset" do
      description = description_fixture()
      assert %Ecto.Changeset{} = Rooms.change_description(description)
    end
  end

  describe "feature" do
    alias Mudverse.Rooms.Feature

    @valid_attrs %{default_description: "some default_description", default_name: "some default_name"}
    @update_attrs %{default_description: "some updated default_description", default_name: "some updated default_name"}
    @invalid_attrs %{default_description: nil, default_name: nil}

    def feature_fixture(attrs \\ %{}) do
      {:ok, feature} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature()

      feature
    end

    test "list_feature/0 returns all feature" do
      feature = feature_fixture()
      assert Rooms.list_feature() == [feature]
    end

    test "get_feature!/1 returns the feature with given id" do
      feature = feature_fixture()
      assert Rooms.get_feature!(feature.id) == feature
    end

    test "create_feature/1 with valid data creates a feature" do
      assert {:ok, %Feature{} = feature} = Rooms.create_feature(@valid_attrs)
      assert feature.default_description == "some default_description"
      assert feature.default_name == "some default_name"
    end

    test "create_feature/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature(@invalid_attrs)
    end

    test "update_feature/2 with valid data updates the feature" do
      feature = feature_fixture()
      assert {:ok, feature} = Rooms.update_feature(feature, @update_attrs)
      assert %Feature{} = feature
      assert feature.default_description == "some updated default_description"
      assert feature.default_name == "some updated default_name"
    end

    test "update_feature/2 with invalid data returns error changeset" do
      feature = feature_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature(feature, @invalid_attrs)
      assert feature == Rooms.get_feature!(feature.id)
    end

    test "delete_feature/1 deletes the feature" do
      feature = feature_fixture()
      assert {:ok, %Feature{}} = Rooms.delete_feature(feature)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature!(feature.id) end
    end

    test "change_feature/1 returns a feature changeset" do
      feature = feature_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature(feature)
    end
  end
end
