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

  describe "exits" do
    alias Mudverse.Rooms.Exit

    @valid_attrs %{default_description: %{}, default_name: "some default_name"}
    @update_attrs %{default_description: %{}, default_name: "some updated default_name"}
    @invalid_attrs %{default_description: nil, default_name: nil}

    def exit_fixture(attrs \\ %{}) do
      {:ok, exit} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit()

      exit
    end

    test "list_exits/0 returns all exits" do
      exit = exit_fixture()
      assert Rooms.list_exits() == [exit]
    end

    test "get_exit!/1 returns the exit with given id" do
      exit = exit_fixture()
      assert Rooms.get_exit!(exit.id) == exit
    end

    test "create_exit/1 with valid data creates a exit" do
      assert {:ok, %Exit{} = exit} = Rooms.create_exit(@valid_attrs)
      assert exit.default_description == %{}
      assert exit.default_name == "some default_name"
    end

    test "create_exit/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit(@invalid_attrs)
    end

    test "update_exit/2 with valid data updates the exit" do
      exit = exit_fixture()
      assert {:ok, exit} = Rooms.update_exit(exit, @update_attrs)
      assert %Exit{} = exit
      assert exit.default_description == %{}
      assert exit.default_name == "some updated default_name"
    end

    test "update_exit/2 with invalid data returns error changeset" do
      exit = exit_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit(exit, @invalid_attrs)
      assert exit == Rooms.get_exit!(exit.id)
    end

    test "delete_exit/1 deletes the exit" do
      exit = exit_fixture()
      assert {:ok, %Exit{}} = Rooms.delete_exit(exit)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit!(exit.id) end
    end

    test "change_exit/1 returns a exit changeset" do
      exit = exit_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit(exit)
    end
  end

  describe "rooms_descriptions" do
    alias Mudverse.Rooms.RoomDescription

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_description_fixture(attrs \\ %{}) do
      {:ok, room_description} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_description()

      room_description
    end

    test "list_rooms_descriptions/0 returns all rooms_descriptions" do
      room_description = room_description_fixture()
      assert Rooms.list_rooms_descriptions() == [room_description]
    end

    test "get_room_description!/1 returns the room_description with given id" do
      room_description = room_description_fixture()
      assert Rooms.get_room_description!(room_description.id) == room_description
    end

    test "create_room_description/1 with valid data creates a room_description" do
      assert {:ok, %RoomDescription{} = room_description} = Rooms.create_room_description(@valid_attrs)
    end

    test "create_room_description/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_description(@invalid_attrs)
    end

    test "update_room_description/2 with valid data updates the room_description" do
      room_description = room_description_fixture()
      assert {:ok, room_description} = Rooms.update_room_description(room_description, @update_attrs)
      assert %RoomDescription{} = room_description
    end

    test "update_room_description/2 with invalid data returns error changeset" do
      room_description = room_description_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_description(room_description, @invalid_attrs)
      assert room_description == Rooms.get_room_description!(room_description.id)
    end

    test "delete_room_description/1 deletes the room_description" do
      room_description = room_description_fixture()
      assert {:ok, %RoomDescription{}} = Rooms.delete_room_description(room_description)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_description!(room_description.id) end
    end

    test "change_room_description/1 returns a room_description changeset" do
      room_description = room_description_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_description(room_description)
    end
  end

  describe "exits_descriptions" do
    alias Mudverse.Rooms.ExitDescription

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_description_fixture(attrs \\ %{}) do
      {:ok, exit_description} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit_description()

      exit_description
    end

    test "list_exits_descriptions/0 returns all exits_descriptions" do
      exit_description = exit_description_fixture()
      assert Rooms.list_exits_descriptions() == [exit_description]
    end

    test "get_exit_description!/1 returns the exit_description with given id" do
      exit_description = exit_description_fixture()
      assert Rooms.get_exit_description!(exit_description.id) == exit_description
    end

    test "create_exit_description/1 with valid data creates a exit_description" do
      assert {:ok, %ExitDescription{} = exit_description} = Rooms.create_exit_description(@valid_attrs)
    end

    test "create_exit_description/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit_description(@invalid_attrs)
    end

    test "update_exit_description/2 with valid data updates the exit_description" do
      exit_description = exit_description_fixture()
      assert {:ok, exit_description} = Rooms.update_exit_description(exit_description, @update_attrs)
      assert %ExitDescription{} = exit_description
    end

    test "update_exit_description/2 with invalid data returns error changeset" do
      exit_description = exit_description_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit_description(exit_description, @invalid_attrs)
      assert exit_description == Rooms.get_exit_description!(exit_description.id)
    end

    test "delete_exit_description/1 deletes the exit_description" do
      exit_description = exit_description_fixture()
      assert {:ok, %ExitDescription{}} = Rooms.delete_exit_description(exit_description)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit_description!(exit_description.id) end
    end

    test "change_exit_description/1 returns a exit_description changeset" do
      exit_description = exit_description_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit_description(exit_description)
    end
  end

  describe "features_descriptions" do
    alias Mudverse.Rooms.FeatureDescription

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_description_fixture(attrs \\ %{}) do
      {:ok, feature_description} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature_description()

      feature_description
    end

    test "list_features_descriptions/0 returns all features_descriptions" do
      feature_description = feature_description_fixture()
      assert Rooms.list_features_descriptions() == [feature_description]
    end

    test "get_feature_description!/1 returns the feature_description with given id" do
      feature_description = feature_description_fixture()
      assert Rooms.get_feature_description!(feature_description.id) == feature_description
    end

    test "create_feature_description/1 with valid data creates a feature_description" do
      assert {:ok, %FeatureDescription{} = feature_description} = Rooms.create_feature_description(@valid_attrs)
    end

    test "create_feature_description/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature_description(@invalid_attrs)
    end

    test "update_feature_description/2 with valid data updates the feature_description" do
      feature_description = feature_description_fixture()
      assert {:ok, feature_description} = Rooms.update_feature_description(feature_description, @update_attrs)
      assert %FeatureDescription{} = feature_description
    end

    test "update_feature_description/2 with invalid data returns error changeset" do
      feature_description = feature_description_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature_description(feature_description, @invalid_attrs)
      assert feature_description == Rooms.get_feature_description!(feature_description.id)
    end

    test "delete_feature_description/1 deletes the feature_description" do
      feature_description = feature_description_fixture()
      assert {:ok, %FeatureDescription{}} = Rooms.delete_feature_description(feature_description)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature_description!(feature_description.id) end
    end

    test "change_feature_description/1 returns a feature_description changeset" do
      feature_description = feature_description_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature_description(feature_description)
    end
  end

  describe "names" do
    alias Mudverse.Rooms.Name

    @valid_attrs %{text: "some text"}
    @update_attrs %{text: "some updated text"}
    @invalid_attrs %{text: nil}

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
      assert name.text == "some text"
    end

    test "create_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_name(@invalid_attrs)
    end

    test "update_name/2 with valid data updates the name" do
      name = name_fixture()
      assert {:ok, name} = Rooms.update_name(name, @update_attrs)
      assert %Name{} = name
      assert name.text == "some updated text"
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

  describe "rooms_features" do
    alias Mudverse.Rooms.RoomFeature

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_feature_fixture(attrs \\ %{}) do
      {:ok, room_feature} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_feature()

      room_feature
    end

    test "list_rooms_features/0 returns all rooms_features" do
      room_feature = room_feature_fixture()
      assert Rooms.list_rooms_features() == [room_feature]
    end

    test "get_room_feature!/1 returns the room_feature with given id" do
      room_feature = room_feature_fixture()
      assert Rooms.get_room_feature!(room_feature.id) == room_feature
    end

    test "create_room_feature/1 with valid data creates a room_feature" do
      assert {:ok, %RoomFeature{} = room_feature} = Rooms.create_room_feature(@valid_attrs)
    end

    test "create_room_feature/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_feature(@invalid_attrs)
    end

    test "update_room_feature/2 with valid data updates the room_feature" do
      room_feature = room_feature_fixture()
      assert {:ok, room_feature} = Rooms.update_room_feature(room_feature, @update_attrs)
      assert %RoomFeature{} = room_feature
    end

    test "update_room_feature/2 with invalid data returns error changeset" do
      room_feature = room_feature_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_feature(room_feature, @invalid_attrs)
      assert room_feature == Rooms.get_room_feature!(room_feature.id)
    end

    test "delete_room_feature/1 deletes the room_feature" do
      room_feature = room_feature_fixture()
      assert {:ok, %RoomFeature{}} = Rooms.delete_room_feature(room_feature)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_feature!(room_feature.id) end
    end

    test "change_room_feature/1 returns a room_feature changeset" do
      room_feature = room_feature_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_feature(room_feature)
    end
  end

  describe "features_features" do
    alias Mudverse.Rooms.FeatureFeature

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_feature_fixture(attrs \\ %{}) do
      {:ok, feature_feature} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature_feature()

      feature_feature
    end

    test "list_features_features/0 returns all features_features" do
      feature_feature = feature_feature_fixture()
      assert Rooms.list_features_features() == [feature_feature]
    end

    test "get_feature_feature!/1 returns the feature_feature with given id" do
      feature_feature = feature_feature_fixture()
      assert Rooms.get_feature_feature!(feature_feature.id) == feature_feature
    end

    test "create_feature_feature/1 with valid data creates a feature_feature" do
      assert {:ok, %FeatureFeature{} = feature_feature} = Rooms.create_feature_feature(@valid_attrs)
    end

    test "create_feature_feature/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature_feature(@invalid_attrs)
    end

    test "update_feature_feature/2 with valid data updates the feature_feature" do
      feature_feature = feature_feature_fixture()
      assert {:ok, feature_feature} = Rooms.update_feature_feature(feature_feature, @update_attrs)
      assert %FeatureFeature{} = feature_feature
    end

    test "update_feature_feature/2 with invalid data returns error changeset" do
      feature_feature = feature_feature_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature_feature(feature_feature, @invalid_attrs)
      assert feature_feature == Rooms.get_feature_feature!(feature_feature.id)
    end

    test "delete_feature_feature/1 deletes the feature_feature" do
      feature_feature = feature_feature_fixture()
      assert {:ok, %FeatureFeature{}} = Rooms.delete_feature_feature(feature_feature)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature_feature!(feature_feature.id) end
    end

    test "change_feature_feature/1 returns a feature_feature changeset" do
      feature_feature = feature_feature_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature_feature(feature_feature)
    end
  end

  describe "rooms_names" do
    alias Mudverse.Rooms.RoomName

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_name_fixture(attrs \\ %{}) do
      {:ok, room_name} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_name()

      room_name
    end

    test "list_rooms_names/0 returns all rooms_names" do
      room_name = room_name_fixture()
      assert Rooms.list_rooms_names() == [room_name]
    end

    test "get_room_name!/1 returns the room_name with given id" do
      room_name = room_name_fixture()
      assert Rooms.get_room_name!(room_name.id) == room_name
    end

    test "create_room_name/1 with valid data creates a room_name" do
      assert {:ok, %RoomName{} = room_name} = Rooms.create_room_name(@valid_attrs)
    end

    test "create_room_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_name(@invalid_attrs)
    end

    test "update_room_name/2 with valid data updates the room_name" do
      room_name = room_name_fixture()
      assert {:ok, room_name} = Rooms.update_room_name(room_name, @update_attrs)
      assert %RoomName{} = room_name
    end

    test "update_room_name/2 with invalid data returns error changeset" do
      room_name = room_name_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_name(room_name, @invalid_attrs)
      assert room_name == Rooms.get_room_name!(room_name.id)
    end

    test "delete_room_name/1 deletes the room_name" do
      room_name = room_name_fixture()
      assert {:ok, %RoomName{}} = Rooms.delete_room_name(room_name)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_name!(room_name.id) end
    end

    test "change_room_name/1 returns a room_name changeset" do
      room_name = room_name_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_name(room_name)
    end
  end

  describe "rooms_titles" do
    alias Mudverse.Rooms.RoomTitle

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_title_fixture(attrs \\ %{}) do
      {:ok, room_title} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_title()

      room_title
    end

    test "list_rooms_titles/0 returns all rooms_titles" do
      room_title = room_title_fixture()
      assert Rooms.list_rooms_titles() == [room_title]
    end

    test "get_room_title!/1 returns the room_title with given id" do
      room_title = room_title_fixture()
      assert Rooms.get_room_title!(room_title.id) == room_title
    end

    test "create_room_title/1 with valid data creates a room_title" do
      assert {:ok, %RoomTitle{} = room_title} = Rooms.create_room_title(@valid_attrs)
    end

    test "create_room_title/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_title(@invalid_attrs)
    end

    test "update_room_title/2 with valid data updates the room_title" do
      room_title = room_title_fixture()
      assert {:ok, room_title} = Rooms.update_room_title(room_title, @update_attrs)
      assert %RoomTitle{} = room_title
    end

    test "update_room_title/2 with invalid data returns error changeset" do
      room_title = room_title_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_title(room_title, @invalid_attrs)
      assert room_title == Rooms.get_room_title!(room_title.id)
    end

    test "delete_room_title/1 deletes the room_title" do
      room_title = room_title_fixture()
      assert {:ok, %RoomTitle{}} = Rooms.delete_room_title(room_title)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_title!(room_title.id) end
    end

    test "change_room_title/1 returns a room_title changeset" do
      room_title = room_title_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_title(room_title)
    end
  end

  describe "exits_names" do
    alias Mudverse.Rooms.ExitName

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_name_fixture(attrs \\ %{}) do
      {:ok, exit_name} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit_name()

      exit_name
    end

    test "list_exits_names/0 returns all exits_names" do
      exit_name = exit_name_fixture()
      assert Rooms.list_exits_names() == [exit_name]
    end

    test "get_exit_name!/1 returns the exit_name with given id" do
      exit_name = exit_name_fixture()
      assert Rooms.get_exit_name!(exit_name.id) == exit_name
    end

    test "create_exit_name/1 with valid data creates a exit_name" do
      assert {:ok, %ExitName{} = exit_name} = Rooms.create_exit_name(@valid_attrs)
    end

    test "create_exit_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit_name(@invalid_attrs)
    end

    test "update_exit_name/2 with valid data updates the exit_name" do
      exit_name = exit_name_fixture()
      assert {:ok, exit_name} = Rooms.update_exit_name(exit_name, @update_attrs)
      assert %ExitName{} = exit_name
    end

    test "update_exit_name/2 with invalid data returns error changeset" do
      exit_name = exit_name_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit_name(exit_name, @invalid_attrs)
      assert exit_name == Rooms.get_exit_name!(exit_name.id)
    end

    test "delete_exit_name/1 deletes the exit_name" do
      exit_name = exit_name_fixture()
      assert {:ok, %ExitName{}} = Rooms.delete_exit_name(exit_name)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit_name!(exit_name.id) end
    end

    test "change_exit_name/1 returns a exit_name changeset" do
      exit_name = exit_name_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit_name(exit_name)
    end
  end

  describe "features_names" do
    alias Mudverse.Rooms.FeatureName

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_name_fixture(attrs \\ %{}) do
      {:ok, feature_name} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature_name()

      feature_name
    end

    test "list_features_names/0 returns all features_names" do
      feature_name = feature_name_fixture()
      assert Rooms.list_features_names() == [feature_name]
    end

    test "get_feature_name!/1 returns the feature_name with given id" do
      feature_name = feature_name_fixture()
      assert Rooms.get_feature_name!(feature_name.id) == feature_name
    end

    test "create_feature_name/1 with valid data creates a feature_name" do
      assert {:ok, %FeatureName{} = feature_name} = Rooms.create_feature_name(@valid_attrs)
    end

    test "create_feature_name/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature_name(@invalid_attrs)
    end

    test "update_feature_name/2 with valid data updates the feature_name" do
      feature_name = feature_name_fixture()
      assert {:ok, feature_name} = Rooms.update_feature_name(feature_name, @update_attrs)
      assert %FeatureName{} = feature_name
    end

    test "update_feature_name/2 with invalid data returns error changeset" do
      feature_name = feature_name_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature_name(feature_name, @invalid_attrs)
      assert feature_name == Rooms.get_feature_name!(feature_name.id)
    end

    test "delete_feature_name/1 deletes the feature_name" do
      feature_name = feature_name_fixture()
      assert {:ok, %FeatureName{}} = Rooms.delete_feature_name(feature_name)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature_name!(feature_name.id) end
    end

    test "change_feature_name/1 returns a feature_name changeset" do
      feature_name = feature_name_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature_name(feature_name)
    end
  end

  describe "states" do
    alias Mudverse.Rooms.State

    @valid_attrs %{name: "some name"}
    @update_attrs %{name: "some updated name"}
    @invalid_attrs %{name: nil}

    def state_fixture(attrs \\ %{}) do
      {:ok, state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state()

      state
    end

    test "list_states/0 returns all states" do
      state = state_fixture()
      assert Rooms.list_states() == [state]
    end

    test "get_state!/1 returns the state with given id" do
      state = state_fixture()
      assert Rooms.get_state!(state.id) == state
    end

    test "create_state/1 with valid data creates a state" do
      assert {:ok, %State{} = state} = Rooms.create_state(@valid_attrs)
      assert state.name == "some name"
    end

    test "create_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state(@invalid_attrs)
    end

    test "update_state/2 with valid data updates the state" do
      state = state_fixture()
      assert {:ok, state} = Rooms.update_state(state, @update_attrs)
      assert %State{} = state
      assert state.name == "some updated name"
    end

    test "update_state/2 with invalid data returns error changeset" do
      state = state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state(state, @invalid_attrs)
      assert state == Rooms.get_state!(state.id)
    end

    test "delete_state/1 deletes the state" do
      state = state_fixture()
      assert {:ok, %State{}} = Rooms.delete_state(state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state!(state.id) end
    end

    test "change_state/1 returns a state changeset" do
      state = state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state(state)
    end
  end

  describe "rooms_states" do
    alias Mudverse.Rooms.RoomState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_state_fixture(attrs \\ %{}) do
      {:ok, room_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_state()

      room_state
    end

    test "list_rooms_states/0 returns all rooms_states" do
      room_state = room_state_fixture()
      assert Rooms.list_rooms_states() == [room_state]
    end

    test "get_room_state!/1 returns the room_state with given id" do
      room_state = room_state_fixture()
      assert Rooms.get_room_state!(room_state.id) == room_state
    end

    test "create_room_state/1 with valid data creates a room_state" do
      assert {:ok, %RoomState{} = room_state} = Rooms.create_room_state(@valid_attrs)
    end

    test "create_room_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_state(@invalid_attrs)
    end

    test "update_room_state/2 with valid data updates the room_state" do
      room_state = room_state_fixture()
      assert {:ok, room_state} = Rooms.update_room_state(room_state, @update_attrs)
      assert %RoomState{} = room_state
    end

    test "update_room_state/2 with invalid data returns error changeset" do
      room_state = room_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_state(room_state, @invalid_attrs)
      assert room_state == Rooms.get_room_state!(room_state.id)
    end

    test "delete_room_state/1 deletes the room_state" do
      room_state = room_state_fixture()
      assert {:ok, %RoomState{}} = Rooms.delete_room_state(room_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_state!(room_state.id) end
    end

    test "change_room_state/1 returns a room_state changeset" do
      room_state = room_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_state(room_state)
    end
  end

  describe "features_states" do
    alias Mudverse.Rooms.FeatureState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_state_fixture(attrs \\ %{}) do
      {:ok, feature_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature_state()

      feature_state
    end

    test "list_features_states/0 returns all features_states" do
      feature_state = feature_state_fixture()
      assert Rooms.list_features_states() == [feature_state]
    end

    test "get_feature_state!/1 returns the feature_state with given id" do
      feature_state = feature_state_fixture()
      assert Rooms.get_feature_state!(feature_state.id) == feature_state
    end

    test "create_feature_state/1 with valid data creates a feature_state" do
      assert {:ok, %FeatureState{} = feature_state} = Rooms.create_feature_state(@valid_attrs)
    end

    test "create_feature_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature_state(@invalid_attrs)
    end

    test "update_feature_state/2 with valid data updates the feature_state" do
      feature_state = feature_state_fixture()
      assert {:ok, feature_state} = Rooms.update_feature_state(feature_state, @update_attrs)
      assert %FeatureState{} = feature_state
    end

    test "update_feature_state/2 with invalid data returns error changeset" do
      feature_state = feature_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature_state(feature_state, @invalid_attrs)
      assert feature_state == Rooms.get_feature_state!(feature_state.id)
    end

    test "delete_feature_state/1 deletes the feature_state" do
      feature_state = feature_state_fixture()
      assert {:ok, %FeatureState{}} = Rooms.delete_feature_state(feature_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature_state!(feature_state.id) end
    end

    test "change_feature_state/1 returns a feature_state changeset" do
      feature_state = feature_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature_state(feature_state)
    end
  end

  describe "conditions" do
    alias Mudverse.Rooms.Condition

    @valid_attrs %{reference: "some reference"}
    @update_attrs %{reference: "some updated reference"}
    @invalid_attrs %{reference: nil}

    def condition_fixture(attrs \\ %{}) do
      {:ok, condition} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_condition()

      condition
    end

    test "list_conditions/0 returns all conditions" do
      condition = condition_fixture()
      assert Rooms.list_conditions() == [condition]
    end

    test "get_condition!/1 returns the condition with given id" do
      condition = condition_fixture()
      assert Rooms.get_condition!(condition.id) == condition
    end

    test "create_condition/1 with valid data creates a condition" do
      assert {:ok, %Condition{} = condition} = Rooms.create_condition(@valid_attrs)
      assert condition.reference == "some reference"
    end

    test "create_condition/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_condition(@invalid_attrs)
    end

    test "update_condition/2 with valid data updates the condition" do
      condition = condition_fixture()
      assert {:ok, condition} = Rooms.update_condition(condition, @update_attrs)
      assert %Condition{} = condition
      assert condition.reference == "some updated reference"
    end

    test "update_condition/2 with invalid data returns error changeset" do
      condition = condition_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_condition(condition, @invalid_attrs)
      assert condition == Rooms.get_condition!(condition.id)
    end

    test "delete_condition/1 deletes the condition" do
      condition = condition_fixture()
      assert {:ok, %Condition{}} = Rooms.delete_condition(condition)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_condition!(condition.id) end
    end

    test "change_condition/1 returns a condition changeset" do
      condition = condition_fixture()
      assert %Ecto.Changeset{} = Rooms.change_condition(condition)
    end
  end

  describe "descriptions_conditions" do
    alias Mudverse.Rooms.DescriptionCondition

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def description_condition_fixture(attrs \\ %{}) do
      {:ok, description_condition} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_description_condition()

      description_condition
    end

    test "list_descriptions_conditions/0 returns all descriptions_conditions" do
      description_condition = description_condition_fixture()
      assert Rooms.list_descriptions_conditions() == [description_condition]
    end

    test "get_description_condition!/1 returns the description_condition with given id" do
      description_condition = description_condition_fixture()
      assert Rooms.get_description_condition!(description_condition.id) == description_condition
    end

    test "create_description_condition/1 with valid data creates a description_condition" do
      assert {:ok, %DescriptionCondition{} = description_condition} = Rooms.create_description_condition(@valid_attrs)
    end

    test "create_description_condition/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_description_condition(@invalid_attrs)
    end

    test "update_description_condition/2 with valid data updates the description_condition" do
      description_condition = description_condition_fixture()
      assert {:ok, description_condition} = Rooms.update_description_condition(description_condition, @update_attrs)
      assert %DescriptionCondition{} = description_condition
    end

    test "update_description_condition/2 with invalid data returns error changeset" do
      description_condition = description_condition_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_description_condition(description_condition, @invalid_attrs)
      assert description_condition == Rooms.get_description_condition!(description_condition.id)
    end

    test "delete_description_condition/1 deletes the description_condition" do
      description_condition = description_condition_fixture()
      assert {:ok, %DescriptionCondition{}} = Rooms.delete_description_condition(description_condition)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_description_condition!(description_condition.id) end
    end

    test "change_description_condition/1 returns a description_condition changeset" do
      description_condition = description_condition_fixture()
      assert %Ecto.Changeset{} = Rooms.change_description_condition(description_condition)
    end
  end

  describe "names_conditions" do
    alias Mudverse.Rooms.NameCondition

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def name_condition_fixture(attrs \\ %{}) do
      {:ok, name_condition} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_name_condition()

      name_condition
    end

    test "list_names_conditions/0 returns all names_conditions" do
      name_condition = name_condition_fixture()
      assert Rooms.list_names_conditions() == [name_condition]
    end

    test "get_name_condition!/1 returns the name_condition with given id" do
      name_condition = name_condition_fixture()
      assert Rooms.get_name_condition!(name_condition.id) == name_condition
    end

    test "create_name_condition/1 with valid data creates a name_condition" do
      assert {:ok, %NameCondition{} = name_condition} = Rooms.create_name_condition(@valid_attrs)
    end

    test "create_name_condition/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_name_condition(@invalid_attrs)
    end

    test "update_name_condition/2 with valid data updates the name_condition" do
      name_condition = name_condition_fixture()
      assert {:ok, name_condition} = Rooms.update_name_condition(name_condition, @update_attrs)
      assert %NameCondition{} = name_condition
    end

    test "update_name_condition/2 with invalid data returns error changeset" do
      name_condition = name_condition_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_name_condition(name_condition, @invalid_attrs)
      assert name_condition == Rooms.get_name_condition!(name_condition.id)
    end

    test "delete_name_condition/1 deletes the name_condition" do
      name_condition = name_condition_fixture()
      assert {:ok, %NameCondition{}} = Rooms.delete_name_condition(name_condition)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_name_condition!(name_condition.id) end
    end

    test "change_name_condition/1 returns a name_condition changeset" do
      name_condition = name_condition_fixture()
      assert %Ecto.Changeset{} = Rooms.change_name_condition(name_condition)
    end
  end

  describe "exits_features" do
    alias Mudverse.Rooms.ExitFeature

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_feature_fixture(attrs \\ %{}) do
      {:ok, exit_feature} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit_feature()

      exit_feature
    end

    test "list_exits_features/0 returns all exits_features" do
      exit_feature = exit_feature_fixture()
      assert Rooms.list_exits_features() == [exit_feature]
    end

    test "get_exit_feature!/1 returns the exit_feature with given id" do
      exit_feature = exit_feature_fixture()
      assert Rooms.get_exit_feature!(exit_feature.id) == exit_feature
    end

    test "create_exit_feature/1 with valid data creates a exit_feature" do
      assert {:ok, %ExitFeature{} = exit_feature} = Rooms.create_exit_feature(@valid_attrs)
    end

    test "create_exit_feature/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit_feature(@invalid_attrs)
    end

    test "update_exit_feature/2 with valid data updates the exit_feature" do
      exit_feature = exit_feature_fixture()
      assert {:ok, exit_feature} = Rooms.update_exit_feature(exit_feature, @update_attrs)
      assert %ExitFeature{} = exit_feature
    end

    test "update_exit_feature/2 with invalid data returns error changeset" do
      exit_feature = exit_feature_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit_feature(exit_feature, @invalid_attrs)
      assert exit_feature == Rooms.get_exit_feature!(exit_feature.id)
    end

    test "delete_exit_feature/1 deletes the exit_feature" do
      exit_feature = exit_feature_fixture()
      assert {:ok, %ExitFeature{}} = Rooms.delete_exit_feature(exit_feature)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit_feature!(exit_feature.id) end
    end

    test "change_exit_feature/1 returns a exit_feature changeset" do
      exit_feature = exit_feature_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit_feature(exit_feature)
    end
  end

  describe "states_allowed_states" do
    alias Mudverse.Rooms.StateAllowedState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def state_allowed_state_fixture(attrs \\ %{}) do
      {:ok, state_allowed_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state_allowed_state()

      state_allowed_state
    end

    test "list_states_allowed_states/0 returns all states_allowed_states" do
      state_allowed_state = state_allowed_state_fixture()
      assert Rooms.list_states_allowed_states() == [state_allowed_state]
    end

    test "get_state_allowed_state!/1 returns the state_allowed_state with given id" do
      state_allowed_state = state_allowed_state_fixture()
      assert Rooms.get_state_allowed_state!(state_allowed_state.id) == state_allowed_state
    end

    test "create_state_allowed_state/1 with valid data creates a state_allowed_state" do
      assert {:ok, %StateAllowedState{} = state_allowed_state} = Rooms.create_state_allowed_state(@valid_attrs)
    end

    test "create_state_allowed_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state_allowed_state(@invalid_attrs)
    end

    test "update_state_allowed_state/2 with valid data updates the state_allowed_state" do
      state_allowed_state = state_allowed_state_fixture()
      assert {:ok, state_allowed_state} = Rooms.update_state_allowed_state(state_allowed_state, @update_attrs)
      assert %StateAllowedState{} = state_allowed_state
    end

    test "update_state_allowed_state/2 with invalid data returns error changeset" do
      state_allowed_state = state_allowed_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state_allowed_state(state_allowed_state, @invalid_attrs)
      assert state_allowed_state == Rooms.get_state_allowed_state!(state_allowed_state.id)
    end

    test "delete_state_allowed_state/1 deletes the state_allowed_state" do
      state_allowed_state = state_allowed_state_fixture()
      assert {:ok, %StateAllowedState{}} = Rooms.delete_state_allowed_state(state_allowed_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state_allowed_state!(state_allowed_state.id) end
    end

    test "change_state_allowed_state/1 returns a state_allowed_state changeset" do
      state_allowed_state = state_allowed_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state_allowed_state(state_allowed_state)
    end
  end

  describe "states_prerequisite_states" do
    alias Mudverse.Rooms.StatePrerequisiteState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def state_prerequisite_state_fixture(attrs \\ %{}) do
      {:ok, state_prerequisite_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state_prerequisite_state()

      state_prerequisite_state
    end

    test "list_states_prerequisite_states/0 returns all states_prerequisite_states" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert Rooms.list_states_prerequisite_states() == [state_prerequisite_state]
    end

    test "get_state_prerequisite_state!/1 returns the state_prerequisite_state with given id" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert Rooms.get_state_prerequisite_state!(state_prerequisite_state.id) == state_prerequisite_state
    end

    test "create_state_prerequisite_state/1 with valid data creates a state_prerequisite_state" do
      assert {:ok, %StatePrerequisiteState{} = state_prerequisite_state} = Rooms.create_state_prerequisite_state(@valid_attrs)
    end

    test "create_state_prerequisite_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state_prerequisite_state(@invalid_attrs)
    end

    test "update_state_prerequisite_state/2 with valid data updates the state_prerequisite_state" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert {:ok, state_prerequisite_state} = Rooms.update_state_prerequisite_state(state_prerequisite_state, @update_attrs)
      assert %StatePrerequisiteState{} = state_prerequisite_state
    end

    test "update_state_prerequisite_state/2 with invalid data returns error changeset" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state_prerequisite_state(state_prerequisite_state, @invalid_attrs)
      assert state_prerequisite_state == Rooms.get_state_prerequisite_state!(state_prerequisite_state.id)
    end

    test "delete_state_prerequisite_state/1 deletes the state_prerequisite_state" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert {:ok, %StatePrerequisiteState{}} = Rooms.delete_state_prerequisite_state(state_prerequisite_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state_prerequisite_state!(state_prerequisite_state.id) end
    end

    test "change_state_prerequisite_state/1 returns a state_prerequisite_state changeset" do
      state_prerequisite_state = state_prerequisite_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state_prerequisite_state(state_prerequisite_state)
    end
  end

  describe "state_triggers" do
    alias Mudverse.Rooms.StateTrigger

    @valid_attrs %{index: 42, reference: "some reference"}
    @update_attrs %{index: 43, reference: "some updated reference"}
    @invalid_attrs %{index: nil, reference: nil}

    def state_trigger_fixture(attrs \\ %{}) do
      {:ok, state_trigger} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state_trigger()

      state_trigger
    end

    test "list_state_triggers/0 returns all state_triggers" do
      state_trigger = state_trigger_fixture()
      assert Rooms.list_state_triggers() == [state_trigger]
    end

    test "get_state_trigger!/1 returns the state_trigger with given id" do
      state_trigger = state_trigger_fixture()
      assert Rooms.get_state_trigger!(state_trigger.id) == state_trigger
    end

    test "create_state_trigger/1 with valid data creates a state_trigger" do
      assert {:ok, %StateTrigger{} = state_trigger} = Rooms.create_state_trigger(@valid_attrs)
      assert state_trigger.index == 42
      assert state_trigger.reference == "some reference"
    end

    test "create_state_trigger/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state_trigger(@invalid_attrs)
    end

    test "update_state_trigger/2 with valid data updates the state_trigger" do
      state_trigger = state_trigger_fixture()
      assert {:ok, state_trigger} = Rooms.update_state_trigger(state_trigger, @update_attrs)
      assert %StateTrigger{} = state_trigger
      assert state_trigger.index == 43
      assert state_trigger.reference == "some updated reference"
    end

    test "update_state_trigger/2 with invalid data returns error changeset" do
      state_trigger = state_trigger_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state_trigger(state_trigger, @invalid_attrs)
      assert state_trigger == Rooms.get_state_trigger!(state_trigger.id)
    end

    test "delete_state_trigger/1 deletes the state_trigger" do
      state_trigger = state_trigger_fixture()
      assert {:ok, %StateTrigger{}} = Rooms.delete_state_trigger(state_trigger)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state_trigger!(state_trigger.id) end
    end

    test "change_state_trigger/1 returns a state_trigger changeset" do
      state_trigger = state_trigger_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state_trigger(state_trigger)
    end
  end

  describe "command_state_triggers" do
    alias Mudverse.Rooms.CommandStateTrigger

    @valid_attrs %{command: "some command", options: %{}}
    @update_attrs %{command: "some updated command", options: %{}}
    @invalid_attrs %{command: nil, options: nil}

    def command_state_trigger_fixture(attrs \\ %{}) do
      {:ok, command_state_trigger} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_command_state_trigger()

      command_state_trigger
    end

    test "list_command_state_triggers/0 returns all command_state_triggers" do
      command_state_trigger = command_state_trigger_fixture()
      assert Rooms.list_command_state_triggers() == [command_state_trigger]
    end

    test "get_command_state_trigger!/1 returns the command_state_trigger with given id" do
      command_state_trigger = command_state_trigger_fixture()
      assert Rooms.get_command_state_trigger!(command_state_trigger.id) == command_state_trigger
    end

    test "create_command_state_trigger/1 with valid data creates a command_state_trigger" do
      assert {:ok, %CommandStateTrigger{} = command_state_trigger} = Rooms.create_command_state_trigger(@valid_attrs)
      assert command_state_trigger.command == "some command"
      assert command_state_trigger.options == %{}
    end

    test "create_command_state_trigger/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_command_state_trigger(@invalid_attrs)
    end

    test "update_command_state_trigger/2 with valid data updates the command_state_trigger" do
      command_state_trigger = command_state_trigger_fixture()
      assert {:ok, command_state_trigger} = Rooms.update_command_state_trigger(command_state_trigger, @update_attrs)
      assert %CommandStateTrigger{} = command_state_trigger
      assert command_state_trigger.command == "some updated command"
      assert command_state_trigger.options == %{}
    end

    test "update_command_state_trigger/2 with invalid data returns error changeset" do
      command_state_trigger = command_state_trigger_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_command_state_trigger(command_state_trigger, @invalid_attrs)
      assert command_state_trigger == Rooms.get_command_state_trigger!(command_state_trigger.id)
    end

    test "delete_command_state_trigger/1 deletes the command_state_trigger" do
      command_state_trigger = command_state_trigger_fixture()
      assert {:ok, %CommandStateTrigger{}} = Rooms.delete_command_state_trigger(command_state_trigger)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_command_state_trigger!(command_state_trigger.id) end
    end

    test "change_command_state_trigger/1 returns a command_state_trigger changeset" do
      command_state_trigger = command_state_trigger_fixture()
      assert %Ecto.Changeset{} = Rooms.change_command_state_trigger(command_state_trigger)
    end
  end

  describe "state_state_triggers" do
    alias Mudverse.Rooms.StateStateTrigger

    @valid_attrs %{active: true, options: %{}}
    @update_attrs %{active: false, options: %{}}
    @invalid_attrs %{active: nil, options: nil}

    def state_state_trigger_fixture(attrs \\ %{}) do
      {:ok, state_state_trigger} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state_state_trigger()

      state_state_trigger
    end

    test "list_state_state_triggers/0 returns all state_state_triggers" do
      state_state_trigger = state_state_trigger_fixture()
      assert Rooms.list_state_state_triggers() == [state_state_trigger]
    end

    test "get_state_state_trigger!/1 returns the state_state_trigger with given id" do
      state_state_trigger = state_state_trigger_fixture()
      assert Rooms.get_state_state_trigger!(state_state_trigger.id) == state_state_trigger
    end

    test "create_state_state_trigger/1 with valid data creates a state_state_trigger" do
      assert {:ok, %StateStateTrigger{} = state_state_trigger} = Rooms.create_state_state_trigger(@valid_attrs)
      assert state_state_trigger.active == true
      assert state_state_trigger.options == %{}
    end

    test "create_state_state_trigger/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state_state_trigger(@invalid_attrs)
    end

    test "update_state_state_trigger/2 with valid data updates the state_state_trigger" do
      state_state_trigger = state_state_trigger_fixture()
      assert {:ok, state_state_trigger} = Rooms.update_state_state_trigger(state_state_trigger, @update_attrs)
      assert %StateStateTrigger{} = state_state_trigger
      assert state_state_trigger.active == false
      assert state_state_trigger.options == %{}
    end

    test "update_state_state_trigger/2 with invalid data returns error changeset" do
      state_state_trigger = state_state_trigger_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state_state_trigger(state_state_trigger, @invalid_attrs)
      assert state_state_trigger == Rooms.get_state_state_trigger!(state_state_trigger.id)
    end

    test "delete_state_state_trigger/1 deletes the state_state_trigger" do
      state_state_trigger = state_state_trigger_fixture()
      assert {:ok, %StateStateTrigger{}} = Rooms.delete_state_state_trigger(state_state_trigger)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state_state_trigger!(state_state_trigger.id) end
    end

    test "change_state_state_trigger/1 returns a state_state_trigger changeset" do
      state_state_trigger = state_state_trigger_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state_state_trigger(state_state_trigger)
    end
  end

  describe "exits_states" do
    alias Mudverse.Rooms.ExitState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_state_fixture(attrs \\ %{}) do
      {:ok, exit_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit_state()

      exit_state
    end

    test "list_exits_states/0 returns all exits_states" do
      exit_state = exit_state_fixture()
      assert Rooms.list_exits_states() == [exit_state]
    end

    test "get_exit_state!/1 returns the exit_state with given id" do
      exit_state = exit_state_fixture()
      assert Rooms.get_exit_state!(exit_state.id) == exit_state
    end

    test "create_exit_state/1 with valid data creates a exit_state" do
      assert {:ok, %ExitState{} = exit_state} = Rooms.create_exit_state(@valid_attrs)
    end

    test "create_exit_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit_state(@invalid_attrs)
    end

    test "update_exit_state/2 with valid data updates the exit_state" do
      exit_state = exit_state_fixture()
      assert {:ok, exit_state} = Rooms.update_exit_state(exit_state, @update_attrs)
      assert %ExitState{} = exit_state
    end

    test "update_exit_state/2 with invalid data returns error changeset" do
      exit_state = exit_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit_state(exit_state, @invalid_attrs)
      assert exit_state == Rooms.get_exit_state!(exit_state.id)
    end

    test "delete_exit_state/1 deletes the exit_state" do
      exit_state = exit_state_fixture()
      assert {:ok, %ExitState{}} = Rooms.delete_exit_state(exit_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit_state!(exit_state.id) end
    end

    test "change_exit_state/1 returns a exit_state changeset" do
      exit_state = exit_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit_state(exit_state)
    end
  end

  describe "rooms_active_states" do
    alias Mudverse.Rooms.RoomActiveState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def room_active_state_fixture(attrs \\ %{}) do
      {:ok, room_active_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_room_active_state()

      room_active_state
    end

    test "list_rooms_active_states/0 returns all rooms_active_states" do
      room_active_state = room_active_state_fixture()
      assert Rooms.list_rooms_active_states() == [room_active_state]
    end

    test "get_room_active_state!/1 returns the room_active_state with given id" do
      room_active_state = room_active_state_fixture()
      assert Rooms.get_room_active_state!(room_active_state.id) == room_active_state
    end

    test "create_room_active_state/1 with valid data creates a room_active_state" do
      assert {:ok, %RoomActiveState{} = room_active_state} = Rooms.create_room_active_state(@valid_attrs)
    end

    test "create_room_active_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_room_active_state(@invalid_attrs)
    end

    test "update_room_active_state/2 with valid data updates the room_active_state" do
      room_active_state = room_active_state_fixture()
      assert {:ok, room_active_state} = Rooms.update_room_active_state(room_active_state, @update_attrs)
      assert %RoomActiveState{} = room_active_state
    end

    test "update_room_active_state/2 with invalid data returns error changeset" do
      room_active_state = room_active_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_room_active_state(room_active_state, @invalid_attrs)
      assert room_active_state == Rooms.get_room_active_state!(room_active_state.id)
    end

    test "delete_room_active_state/1 deletes the room_active_state" do
      room_active_state = room_active_state_fixture()
      assert {:ok, %RoomActiveState{}} = Rooms.delete_room_active_state(room_active_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_room_active_state!(room_active_state.id) end
    end

    test "change_room_active_state/1 returns a room_active_state changeset" do
      room_active_state = room_active_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_room_active_state(room_active_state)
    end
  end

  describe "features_active_states" do
    alias Mudverse.Rooms.FeatureActiveState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_active_state_fixture(attrs \\ %{}) do
      {:ok, feature_active_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_feature_active_state()

      feature_active_state
    end

    test "list_features_active_states/0 returns all features_active_states" do
      feature_active_state = feature_active_state_fixture()
      assert Rooms.list_features_active_states() == [feature_active_state]
    end

    test "get_feature_active_state!/1 returns the feature_active_state with given id" do
      feature_active_state = feature_active_state_fixture()
      assert Rooms.get_feature_active_state!(feature_active_state.id) == feature_active_state
    end

    test "create_feature_active_state/1 with valid data creates a feature_active_state" do
      assert {:ok, %FeatureActiveState{} = feature_active_state} = Rooms.create_feature_active_state(@valid_attrs)
    end

    test "create_feature_active_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_feature_active_state(@invalid_attrs)
    end

    test "update_feature_active_state/2 with valid data updates the feature_active_state" do
      feature_active_state = feature_active_state_fixture()
      assert {:ok, feature_active_state} = Rooms.update_feature_active_state(feature_active_state, @update_attrs)
      assert %FeatureActiveState{} = feature_active_state
    end

    test "update_feature_active_state/2 with invalid data returns error changeset" do
      feature_active_state = feature_active_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_feature_active_state(feature_active_state, @invalid_attrs)
      assert feature_active_state == Rooms.get_feature_active_state!(feature_active_state.id)
    end

    test "delete_feature_active_state/1 deletes the feature_active_state" do
      feature_active_state = feature_active_state_fixture()
      assert {:ok, %FeatureActiveState{}} = Rooms.delete_feature_active_state(feature_active_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_feature_active_state!(feature_active_state.id) end
    end

    test "change_feature_active_state/1 returns a feature_active_state changeset" do
      feature_active_state = feature_active_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_feature_active_state(feature_active_state)
    end
  end

  describe "exits_active_states" do
    alias Mudverse.Rooms.ExitActiveState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_active_state_fixture(attrs \\ %{}) do
      {:ok, exit_active_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_exit_active_state()

      exit_active_state
    end

    test "list_exits_active_states/0 returns all exits_active_states" do
      exit_active_state = exit_active_state_fixture()
      assert Rooms.list_exits_active_states() == [exit_active_state]
    end

    test "get_exit_active_state!/1 returns the exit_active_state with given id" do
      exit_active_state = exit_active_state_fixture()
      assert Rooms.get_exit_active_state!(exit_active_state.id) == exit_active_state
    end

    test "create_exit_active_state/1 with valid data creates a exit_active_state" do
      assert {:ok, %ExitActiveState{} = exit_active_state} = Rooms.create_exit_active_state(@valid_attrs)
    end

    test "create_exit_active_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_exit_active_state(@invalid_attrs)
    end

    test "update_exit_active_state/2 with valid data updates the exit_active_state" do
      exit_active_state = exit_active_state_fixture()
      assert {:ok, exit_active_state} = Rooms.update_exit_active_state(exit_active_state, @update_attrs)
      assert %ExitActiveState{} = exit_active_state
    end

    test "update_exit_active_state/2 with invalid data returns error changeset" do
      exit_active_state = exit_active_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_exit_active_state(exit_active_state, @invalid_attrs)
      assert exit_active_state == Rooms.get_exit_active_state!(exit_active_state.id)
    end

    test "delete_exit_active_state/1 deletes the exit_active_state" do
      exit_active_state = exit_active_state_fixture()
      assert {:ok, %ExitActiveState{}} = Rooms.delete_exit_active_state(exit_active_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_exit_active_state!(exit_active_state.id) end
    end

    test "change_exit_active_state/1 returns a exit_active_state changeset" do
      exit_active_state = exit_active_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_exit_active_state(exit_active_state)
    end
  end

  describe "state_types" do
    alias Mudverse.Rooms.StateType

    @valid_attrs %{name: "some name"}
    @update_attrs %{name: "some updated name"}
    @invalid_attrs %{name: nil}

    def state_type_fixture(attrs \\ %{}) do
      {:ok, state_type} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_state_type()

      state_type
    end

    test "list_state_types/0 returns all state_types" do
      state_type = state_type_fixture()
      assert Rooms.list_state_types() == [state_type]
    end

    test "get_state_type!/1 returns the state_type with given id" do
      state_type = state_type_fixture()
      assert Rooms.get_state_type!(state_type.id) == state_type
    end

    test "create_state_type/1 with valid data creates a state_type" do
      assert {:ok, %StateType{} = state_type} = Rooms.create_state_type(@valid_attrs)
      assert state_type.name == "some name"
    end

    test "create_state_type/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_state_type(@invalid_attrs)
    end

    test "update_state_type/2 with valid data updates the state_type" do
      state_type = state_type_fixture()
      assert {:ok, state_type} = Rooms.update_state_type(state_type, @update_attrs)
      assert %StateType{} = state_type
      assert state_type.name == "some updated name"
    end

    test "update_state_type/2 with invalid data returns error changeset" do
      state_type = state_type_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_state_type(state_type, @invalid_attrs)
      assert state_type == Rooms.get_state_type!(state_type.id)
    end

    test "delete_state_type/1 deletes the state_type" do
      state_type = state_type_fixture()
      assert {:ok, %StateType{}} = Rooms.delete_state_type(state_type)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_state_type!(state_type.id) end
    end

    test "change_state_type/1 returns a state_type changeset" do
      state_type = state_type_fixture()
      assert %Ecto.Changeset{} = Rooms.change_state_type(state_type)
    end
  end

  describe "describables" do
    alias Mudverse.Rooms.Describable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def describable_fixture(attrs \\ %{}) do
      {:ok, describable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_describable()

      describable
    end

    test "list_describables/0 returns all describables" do
      describable = describable_fixture()
      assert Rooms.list_describables() == [describable]
    end

    test "get_describable!/1 returns the describable with given id" do
      describable = describable_fixture()
      assert Rooms.get_describable!(describable.id) == describable
    end

    test "create_describable/1 with valid data creates a describable" do
      assert {:ok, %Describable{} = describable} = Rooms.create_describable(@valid_attrs)
    end

    test "create_describable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_describable(@invalid_attrs)
    end

    test "update_describable/2 with valid data updates the describable" do
      describable = describable_fixture()
      assert {:ok, describable} = Rooms.update_describable(describable, @update_attrs)
      assert %Describable{} = describable
    end

    test "update_describable/2 with invalid data returns error changeset" do
      describable = describable_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_describable(describable, @invalid_attrs)
      assert describable == Rooms.get_describable!(describable.id)
    end

    test "delete_describable/1 deletes the describable" do
      describable = describable_fixture()
      assert {:ok, %Describable{}} = Rooms.delete_describable(describable)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_describable!(describable.id) end
    end

    test "change_describable/1 returns a describable changeset" do
      describable = describable_fixture()
      assert %Ecto.Changeset{} = Rooms.change_describable(describable)
    end
  end

  describe "nameables" do
    alias Mudverse.Rooms.Nameable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def nameable_fixture(attrs \\ %{}) do
      {:ok, nameable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_nameable()

      nameable
    end

    test "list_nameables/0 returns all nameables" do
      nameable = nameable_fixture()
      assert Rooms.list_nameables() == [nameable]
    end

    test "get_nameable!/1 returns the nameable with given id" do
      nameable = nameable_fixture()
      assert Rooms.get_nameable!(nameable.id) == nameable
    end

    test "create_nameable/1 with valid data creates a nameable" do
      assert {:ok, %Nameable{} = nameable} = Rooms.create_nameable(@valid_attrs)
    end

    test "create_nameable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_nameable(@invalid_attrs)
    end

    test "update_nameable/2 with valid data updates the nameable" do
      nameable = nameable_fixture()
      assert {:ok, nameable} = Rooms.update_nameable(nameable, @update_attrs)
      assert %Nameable{} = nameable
    end

    test "update_nameable/2 with invalid data returns error changeset" do
      nameable = nameable_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_nameable(nameable, @invalid_attrs)
      assert nameable == Rooms.get_nameable!(nameable.id)
    end

    test "delete_nameable/1 deletes the nameable" do
      nameable = nameable_fixture()
      assert {:ok, %Nameable{}} = Rooms.delete_nameable(nameable)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_nameable!(nameable.id) end
    end

    test "change_nameable/1 returns a nameable changeset" do
      nameable = nameable_fixture()
      assert %Ecto.Changeset{} = Rooms.change_nameable(nameable)
    end
  end

  describe "featurables" do
    alias Mudverse.Rooms.Featurable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def featurable_fixture(attrs \\ %{}) do
      {:ok, featurable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_featurable()

      featurable
    end

    test "list_featurables/0 returns all featurables" do
      featurable = featurable_fixture()
      assert Rooms.list_featurables() == [featurable]
    end

    test "get_featurable!/1 returns the featurable with given id" do
      featurable = featurable_fixture()
      assert Rooms.get_featurable!(featurable.id) == featurable
    end

    test "create_featurable/1 with valid data creates a featurable" do
      assert {:ok, %Featurable{} = featurable} = Rooms.create_featurable(@valid_attrs)
    end

    test "create_featurable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_featurable(@invalid_attrs)
    end

    test "update_featurable/2 with valid data updates the featurable" do
      featurable = featurable_fixture()
      assert {:ok, featurable} = Rooms.update_featurable(featurable, @update_attrs)
      assert %Featurable{} = featurable
    end

    test "update_featurable/2 with invalid data returns error changeset" do
      featurable = featurable_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_featurable(featurable, @invalid_attrs)
      assert featurable == Rooms.get_featurable!(featurable.id)
    end

    test "delete_featurable/1 deletes the featurable" do
      featurable = featurable_fixture()
      assert {:ok, %Featurable{}} = Rooms.delete_featurable(featurable)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_featurable!(featurable.id) end
    end

    test "change_featurable/1 returns a featurable changeset" do
      featurable = featurable_fixture()
      assert %Ecto.Changeset{} = Rooms.change_featurable(featurable)
    end
  end

  describe "stateable" do
    alias Mudverse.Rooms.Stateable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def stateable_fixture(attrs \\ %{}) do
      {:ok, stateable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_stateable()

      stateable
    end

    test "list_stateable/0 returns all stateable" do
      stateable = stateable_fixture()
      assert Rooms.list_stateable() == [stateable]
    end

    test "get_stateable!/1 returns the stateable with given id" do
      stateable = stateable_fixture()
      assert Rooms.get_stateable!(stateable.id) == stateable
    end

    test "create_stateable/1 with valid data creates a stateable" do
      assert {:ok, %Stateable{} = stateable} = Rooms.create_stateable(@valid_attrs)
    end

    test "create_stateable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_stateable(@invalid_attrs)
    end

    test "update_stateable/2 with valid data updates the stateable" do
      stateable = stateable_fixture()
      assert {:ok, stateable} = Rooms.update_stateable(stateable, @update_attrs)
      assert %Stateable{} = stateable
    end

    test "update_stateable/2 with invalid data returns error changeset" do
      stateable = stateable_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_stateable(stateable, @invalid_attrs)
      assert stateable == Rooms.get_stateable!(stateable.id)
    end

    test "delete_stateable/1 deletes the stateable" do
      stateable = stateable_fixture()
      assert {:ok, %Stateable{}} = Rooms.delete_stateable(stateable)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_stateable!(stateable.id) end
    end

    test "change_stateable/1 returns a stateable changeset" do
      stateable = stateable_fixture()
      assert %Ecto.Changeset{} = Rooms.change_stateable(stateable)
    end
  end

  describe "conditionable" do
    alias Mudverse.Rooms.Conditionable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def conditionable_fixture(attrs \\ %{}) do
      {:ok, conditionable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_conditionable()

      conditionable
    end

    test "list_conditionable/0 returns all conditionable" do
      conditionable = conditionable_fixture()
      assert Rooms.list_conditionable() == [conditionable]
    end

    test "get_conditionable!/1 returns the conditionable with given id" do
      conditionable = conditionable_fixture()
      assert Rooms.get_conditionable!(conditionable.id) == conditionable
    end

    test "create_conditionable/1 with valid data creates a conditionable" do
      assert {:ok, %Conditionable{} = conditionable} = Rooms.create_conditionable(@valid_attrs)
    end

    test "create_conditionable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_conditionable(@invalid_attrs)
    end

    test "update_conditionable/2 with valid data updates the conditionable" do
      conditionable = conditionable_fixture()
      assert {:ok, conditionable} = Rooms.update_conditionable(conditionable, @update_attrs)
      assert %Conditionable{} = conditionable
    end

    test "update_conditionable/2 with invalid data returns error changeset" do
      conditionable = conditionable_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_conditionable(conditionable, @invalid_attrs)
      assert conditionable == Rooms.get_conditionable!(conditionable.id)
    end

    test "delete_conditionable/1 deletes the conditionable" do
      conditionable = conditionable_fixture()
      assert {:ok, %Conditionable{}} = Rooms.delete_conditionable(conditionable)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_conditionable!(conditionable.id) end
    end

    test "change_conditionable/1 returns a conditionable changeset" do
      conditionable = conditionable_fixture()
      assert %Ecto.Changeset{} = Rooms.change_conditionable(conditionable)
    end
  end

  describe "regions" do
    alias Mudverse.Rooms.Region

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def region_fixture(attrs \\ %{}) do
      {:ok, region} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_region()

      region
    end

    test "list_regions/0 returns all regions" do
      region = region_fixture()
      assert Rooms.list_regions() == [region]
    end

    test "get_region!/1 returns the region with given id" do
      region = region_fixture()
      assert Rooms.get_region!(region.id) == region
    end

    test "create_region/1 with valid data creates a region" do
      assert {:ok, %Region{} = region} = Rooms.create_region(@valid_attrs)
    end

    test "create_region/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_region(@invalid_attrs)
    end

    test "update_region/2 with valid data updates the region" do
      region = region_fixture()
      assert {:ok, region} = Rooms.update_region(region, @update_attrs)
      assert %Region{} = region
    end

    test "update_region/2 with invalid data returns error changeset" do
      region = region_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_region(region, @invalid_attrs)
      assert region == Rooms.get_region!(region.id)
    end

    test "delete_region/1 deletes the region" do
      region = region_fixture()
      assert {:ok, %Region{}} = Rooms.delete_region(region)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_region!(region.id) end
    end

    test "change_region/1 returns a region changeset" do
      region = region_fixture()
      assert %Ecto.Changeset{} = Rooms.change_region(region)
    end
  end

  describe "conditioning_states" do
    alias Mudverse.Rooms.ConditioningState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def conditioning_state_fixture(attrs \\ %{}) do
      {:ok, conditioning_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_conditioning_state()

      conditioning_state
    end

    test "list_conditioning_states/0 returns all conditioning_states" do
      conditioning_state = conditioning_state_fixture()
      assert Rooms.list_conditioning_states() == [conditioning_state]
    end

    test "get_conditioning_state!/1 returns the conditioning_state with given id" do
      conditioning_state = conditioning_state_fixture()
      assert Rooms.get_conditioning_state!(conditioning_state.id) == conditioning_state
    end

    test "create_conditioning_state/1 with valid data creates a conditioning_state" do
      assert {:ok, %ConditioningState{} = conditioning_state} = Rooms.create_conditioning_state(@valid_attrs)
    end

    test "create_conditioning_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_conditioning_state(@invalid_attrs)
    end

    test "update_conditioning_state/2 with valid data updates the conditioning_state" do
      conditioning_state = conditioning_state_fixture()
      assert {:ok, conditioning_state} = Rooms.update_conditioning_state(conditioning_state, @update_attrs)
      assert %ConditioningState{} = conditioning_state
    end

    test "update_conditioning_state/2 with invalid data returns error changeset" do
      conditioning_state = conditioning_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_conditioning_state(conditioning_state, @invalid_attrs)
      assert conditioning_state == Rooms.get_conditioning_state!(conditioning_state.id)
    end

    test "delete_conditioning_state/1 deletes the conditioning_state" do
      conditioning_state = conditioning_state_fixture()
      assert {:ok, %ConditioningState{}} = Rooms.delete_conditioning_state(conditioning_state)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_conditioning_state!(conditioning_state.id) end
    end

    test "change_conditioning_state/1 returns a conditioning_state changeset" do
      conditioning_state = conditioning_state_fixture()
      assert %Ecto.Changeset{} = Rooms.change_conditioning_state(conditioning_state)
    end
  end

  describe "condition_sets" do
    alias Mudverse.Rooms.ConditionSet

    @valid_attrs %{operator: "some operator"}
    @update_attrs %{operator: "some updated operator"}
    @invalid_attrs %{operator: nil}

    def condition_set_fixture(attrs \\ %{}) do
      {:ok, condition_set} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Rooms.create_condition_set()

      condition_set
    end

    test "list_condition_sets/0 returns all condition_sets" do
      condition_set = condition_set_fixture()
      assert Rooms.list_condition_sets() == [condition_set]
    end

    test "get_condition_set!/1 returns the condition_set with given id" do
      condition_set = condition_set_fixture()
      assert Rooms.get_condition_set!(condition_set.id) == condition_set
    end

    test "create_condition_set/1 with valid data creates a condition_set" do
      assert {:ok, %ConditionSet{} = condition_set} = Rooms.create_condition_set(@valid_attrs)
      assert condition_set.operator == "some operator"
    end

    test "create_condition_set/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Rooms.create_condition_set(@invalid_attrs)
    end

    test "update_condition_set/2 with valid data updates the condition_set" do
      condition_set = condition_set_fixture()
      assert {:ok, condition_set} = Rooms.update_condition_set(condition_set, @update_attrs)
      assert %ConditionSet{} = condition_set
      assert condition_set.operator == "some updated operator"
    end

    test "update_condition_set/2 with invalid data returns error changeset" do
      condition_set = condition_set_fixture()
      assert {:error, %Ecto.Changeset{}} = Rooms.update_condition_set(condition_set, @invalid_attrs)
      assert condition_set == Rooms.get_condition_set!(condition_set.id)
    end

    test "delete_condition_set/1 deletes the condition_set" do
      condition_set = condition_set_fixture()
      assert {:ok, %ConditionSet{}} = Rooms.delete_condition_set(condition_set)
      assert_raise Ecto.NoResultsError, fn -> Rooms.get_condition_set!(condition_set.id) end
    end

    test "change_condition_set/1 returns a condition_set changeset" do
      condition_set = condition_set_fixture()
      assert %Ecto.Changeset{} = Rooms.change_condition_set(condition_set)
    end
  end
end
