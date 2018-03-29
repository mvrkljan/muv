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

  describe "describables" do
    alias Mudverse.Admin.Describable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def describable_fixture(attrs \\ %{}) do
      {:ok, describable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_describable()

      describable
    end

    test "list_describables/0 returns all describables" do
      describable = describable_fixture()
      assert Admin.list_describables() == [describable]
    end

    test "get_describable!/1 returns the describable with given id" do
      describable = describable_fixture()
      assert Admin.get_describable!(describable.id) == describable
    end

    test "create_describable/1 with valid data creates a describable" do
      assert {:ok, %Describable{} = describable} = Admin.create_describable(@valid_attrs)
    end

    test "create_describable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_describable(@invalid_attrs)
    end

    test "update_describable/2 with valid data updates the describable" do
      describable = describable_fixture()
      assert {:ok, describable} = Admin.update_describable(describable, @update_attrs)
      assert %Describable{} = describable
    end

    test "update_describable/2 with invalid data returns error changeset" do
      describable = describable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_describable(describable, @invalid_attrs)
      assert describable == Admin.get_describable!(describable.id)
    end

    test "delete_describable/1 deletes the describable" do
      describable = describable_fixture()
      assert {:ok, %Describable{}} = Admin.delete_describable(describable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_describable!(describable.id) end
    end

    test "change_describable/1 returns a describable changeset" do
      describable = describable_fixture()
      assert %Ecto.Changeset{} = Admin.change_describable(describable)
    end
  end

  describe "nameables" do
    alias Mudverse.Admin.Nameable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def nameable_fixture(attrs \\ %{}) do
      {:ok, nameable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_nameable()

      nameable
    end

    test "list_nameables/0 returns all nameables" do
      nameable = nameable_fixture()
      assert Admin.list_nameables() == [nameable]
    end

    test "get_nameable!/1 returns the nameable with given id" do
      nameable = nameable_fixture()
      assert Admin.get_nameable!(nameable.id) == nameable
    end

    test "create_nameable/1 with valid data creates a nameable" do
      assert {:ok, %Nameable{} = nameable} = Admin.create_nameable(@valid_attrs)
    end

    test "create_nameable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_nameable(@invalid_attrs)
    end

    test "update_nameable/2 with valid data updates the nameable" do
      nameable = nameable_fixture()
      assert {:ok, nameable} = Admin.update_nameable(nameable, @update_attrs)
      assert %Nameable{} = nameable
    end

    test "update_nameable/2 with invalid data returns error changeset" do
      nameable = nameable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_nameable(nameable, @invalid_attrs)
      assert nameable == Admin.get_nameable!(nameable.id)
    end

    test "delete_nameable/1 deletes the nameable" do
      nameable = nameable_fixture()
      assert {:ok, %Nameable{}} = Admin.delete_nameable(nameable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_nameable!(nameable.id) end
    end

    test "change_nameable/1 returns a nameable changeset" do
      nameable = nameable_fixture()
      assert %Ecto.Changeset{} = Admin.change_nameable(nameable)
    end
  end

  describe "names" do
    alias Mudverse.Admin.Name

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def name_fixture(attrs \\ %{}) do
      {:ok, name} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_name()

      name
    end

    test "list_names/0 returns all names" do
      name = name_fixture()
      assert Admin.list_names() == [name]
    end

    test "get_name!/1 returns the name with given id" do
      name = name_fixture()
      assert Admin.get_name!(name.id) == name
    end

    test "create_name/1 with valid data creates a name" do
      assert {:ok, %Name{} = name} = Admin.create_name(@valid_attrs)
    end

    test "create_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_name(@invalid_attrs)
    end

    test "update_name/2 with valid data updates the name" do
      name = name_fixture()
      assert {:ok, name} = Admin.update_name(name, @update_attrs)
      assert %Name{} = name
    end

    test "update_name/2 with invalid data returns error changeset" do
      name = name_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_name(name, @invalid_attrs)
      assert name == Admin.get_name!(name.id)
    end

    test "delete_name/1 deletes the name" do
      name = name_fixture()
      assert {:ok, %Name{}} = Admin.delete_name(name)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_name!(name.id) end
    end

    test "change_name/1 returns a name changeset" do
      name = name_fixture()
      assert %Ecto.Changeset{} = Admin.change_name(name)
    end
  end
end
