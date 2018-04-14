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

  describe "states" do
    alias Mudverse.Admin.Stateable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def stateable_fixture(attrs \\ %{}) do
      {:ok, stateable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_stateable()

      stateable
    end

    test "list_states/0 returns all states" do
      stateable = stateable_fixture()
      assert Admin.list_states() == [stateable]
    end

    test "get_stateable!/1 returns the stateable with given id" do
      stateable = stateable_fixture()
      assert Admin.get_stateable!(stateable.id) == stateable
    end

    test "create_stateable/1 with valid data creates a stateable" do
      assert {:ok, %Stateable{} = stateable} = Admin.create_stateable(@valid_attrs)
    end

    test "create_stateable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_stateable(@invalid_attrs)
    end

    test "update_stateable/2 with valid data updates the stateable" do
      stateable = stateable_fixture()
      assert {:ok, stateable} = Admin.update_stateable(stateable, @update_attrs)
      assert %Stateable{} = stateable
    end

    test "update_stateable/2 with invalid data returns error changeset" do
      stateable = stateable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_stateable(stateable, @invalid_attrs)
      assert stateable == Admin.get_stateable!(stateable.id)
    end

    test "delete_stateable/1 deletes the stateable" do
      stateable = stateable_fixture()
      assert {:ok, %Stateable{}} = Admin.delete_stateable(stateable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_stateable!(stateable.id) end
    end

    test "change_stateable/1 returns a stateable changeset" do
      stateable = stateable_fixture()
      assert %Ecto.Changeset{} = Admin.change_stateable(stateable)
    end
  end

  describe "stateables" do
    alias Mudverse.Admin.Stateable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def stateable_fixture(attrs \\ %{}) do
      {:ok, stateable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_stateable()

      stateable
    end

    test "list_stateables/0 returns all stateables" do
      stateable = stateable_fixture()
      assert Admin.list_stateables() == [stateable]
    end

    test "get_stateable!/1 returns the stateable with given id" do
      stateable = stateable_fixture()
      assert Admin.get_stateable!(stateable.id) == stateable
    end

    test "create_stateable/1 with valid data creates a stateable" do
      assert {:ok, %Stateable{} = stateable} = Admin.create_stateable(@valid_attrs)
    end

    test "create_stateable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_stateable(@invalid_attrs)
    end

    test "update_stateable/2 with valid data updates the stateable" do
      stateable = stateable_fixture()
      assert {:ok, stateable} = Admin.update_stateable(stateable, @update_attrs)
      assert %Stateable{} = stateable
    end

    test "update_stateable/2 with invalid data returns error changeset" do
      stateable = stateable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_stateable(stateable, @invalid_attrs)
      assert stateable == Admin.get_stateable!(stateable.id)
    end

    test "delete_stateable/1 deletes the stateable" do
      stateable = stateable_fixture()
      assert {:ok, %Stateable{}} = Admin.delete_stateable(stateable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_stateable!(stateable.id) end
    end

    test "change_stateable/1 returns a stateable changeset" do
      stateable = stateable_fixture()
      assert %Ecto.Changeset{} = Admin.change_stateable(stateable)
    end
  end

  describe "states" do
    alias Mudverse.Admin.States

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def states_fixture(attrs \\ %{}) do
      {:ok, states} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_states()

      states
    end

    test "list_states/0 returns all states" do
      states = states_fixture()
      assert Admin.list_states() == [states]
    end

    test "get_states!/1 returns the states with given id" do
      states = states_fixture()
      assert Admin.get_states!(states.id) == states
    end

    test "create_states/1 with valid data creates a states" do
      assert {:ok, %States{} = states} = Admin.create_states(@valid_attrs)
    end

    test "create_states/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_states(@invalid_attrs)
    end

    test "update_states/2 with valid data updates the states" do
      states = states_fixture()
      assert {:ok, states} = Admin.update_states(states, @update_attrs)
      assert %States{} = states
    end

    test "update_states/2 with invalid data returns error changeset" do
      states = states_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_states(states, @invalid_attrs)
      assert states == Admin.get_states!(states.id)
    end

    test "delete_states/1 deletes the states" do
      states = states_fixture()
      assert {:ok, %States{}} = Admin.delete_states(states)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_states!(states.id) end
    end

    test "change_states/1 returns a states changeset" do
      states = states_fixture()
      assert %Ecto.Changeset{} = Admin.change_states(states)
    end
  end

  describe "conditionables" do
    alias Mudverse.Admin.Conditionable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def conditionable_fixture(attrs \\ %{}) do
      {:ok, conditionable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_conditionable()

      conditionable
    end

    test "list_conditionables/0 returns all conditionables" do
      conditionable = conditionable_fixture()
      assert Admin.list_conditionables() == [conditionable]
    end

    test "get_conditionable!/1 returns the conditionable with given id" do
      conditionable = conditionable_fixture()
      assert Admin.get_conditionable!(conditionable.id) == conditionable
    end

    test "create_conditionable/1 with valid data creates a conditionable" do
      assert {:ok, %Conditionable{} = conditionable} = Admin.create_conditionable(@valid_attrs)
    end

    test "create_conditionable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_conditionable(@invalid_attrs)
    end

    test "update_conditionable/2 with valid data updates the conditionable" do
      conditionable = conditionable_fixture()
      assert {:ok, conditionable} = Admin.update_conditionable(conditionable, @update_attrs)
      assert %Conditionable{} = conditionable
    end

    test "update_conditionable/2 with invalid data returns error changeset" do
      conditionable = conditionable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_conditionable(conditionable, @invalid_attrs)
      assert conditionable == Admin.get_conditionable!(conditionable.id)
    end

    test "delete_conditionable/1 deletes the conditionable" do
      conditionable = conditionable_fixture()
      assert {:ok, %Conditionable{}} = Admin.delete_conditionable(conditionable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_conditionable!(conditionable.id) end
    end

    test "change_conditionable/1 returns a conditionable changeset" do
      conditionable = conditionable_fixture()
      assert %Ecto.Changeset{} = Admin.change_conditionable(conditionable)
    end
  end

  describe "condition_sets" do
    alias Mudverse.Admin.ConditionSet

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def condition_set_fixture(attrs \\ %{}) do
      {:ok, condition_set} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_condition_set()

      condition_set
    end

    test "list_condition_sets/0 returns all condition_sets" do
      condition_set = condition_set_fixture()
      assert Admin.list_condition_sets() == [condition_set]
    end

    test "get_condition_set!/1 returns the condition_set with given id" do
      condition_set = condition_set_fixture()
      assert Admin.get_condition_set!(condition_set.id) == condition_set
    end

    test "create_condition_set/1 with valid data creates a condition_set" do
      assert {:ok, %ConditionSet{} = condition_set} = Admin.create_condition_set(@valid_attrs)
    end

    test "create_condition_set/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_condition_set(@invalid_attrs)
    end

    test "update_condition_set/2 with valid data updates the condition_set" do
      condition_set = condition_set_fixture()
      assert {:ok, condition_set} = Admin.update_condition_set(condition_set, @update_attrs)
      assert %ConditionSet{} = condition_set
    end

    test "update_condition_set/2 with invalid data returns error changeset" do
      condition_set = condition_set_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_condition_set(condition_set, @invalid_attrs)
      assert condition_set == Admin.get_condition_set!(condition_set.id)
    end

    test "delete_condition_set/1 deletes the condition_set" do
      condition_set = condition_set_fixture()
      assert {:ok, %ConditionSet{}} = Admin.delete_condition_set(condition_set)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_condition_set!(condition_set.id) end
    end

    test "change_condition_set/1 returns a condition_set changeset" do
      condition_set = condition_set_fixture()
      assert %Ecto.Changeset{} = Admin.change_condition_set(condition_set)
    end
  end

  describe "condition_states" do
    alias Mudverse.Admin.ConditionState

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def condition_state_fixture(attrs \\ %{}) do
      {:ok, condition_state} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_condition_state()

      condition_state
    end

    test "list_condition_states/0 returns all condition_states" do
      condition_state = condition_state_fixture()
      assert Admin.list_condition_states() == [condition_state]
    end

    test "get_condition_state!/1 returns the condition_state with given id" do
      condition_state = condition_state_fixture()
      assert Admin.get_condition_state!(condition_state.id) == condition_state
    end

    test "create_condition_state/1 with valid data creates a condition_state" do
      assert {:ok, %ConditionState{} = condition_state} = Admin.create_condition_state(@valid_attrs)
    end

    test "create_condition_state/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_condition_state(@invalid_attrs)
    end

    test "update_condition_state/2 with valid data updates the condition_state" do
      condition_state = condition_state_fixture()
      assert {:ok, condition_state} = Admin.update_condition_state(condition_state, @update_attrs)
      assert %ConditionState{} = condition_state
    end

    test "update_condition_state/2 with invalid data returns error changeset" do
      condition_state = condition_state_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_condition_state(condition_state, @invalid_attrs)
      assert condition_state == Admin.get_condition_state!(condition_state.id)
    end

    test "delete_condition_state/1 deletes the condition_state" do
      condition_state = condition_state_fixture()
      assert {:ok, %ConditionState{}} = Admin.delete_condition_state(condition_state)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_condition_state!(condition_state.id) end
    end

    test "change_condition_state/1 returns a condition_state changeset" do
      condition_state = condition_state_fixture()
      assert %Ecto.Changeset{} = Admin.change_condition_state(condition_state)
    end
  end

  describe "features" do
    alias Mudverse.Admin.Feature

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def feature_fixture(attrs \\ %{}) do
      {:ok, feature} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_feature()

      feature
    end

    test "list_features/0 returns all features" do
      feature = feature_fixture()
      assert Admin.list_features() == [feature]
    end

    test "get_feature!/1 returns the feature with given id" do
      feature = feature_fixture()
      assert Admin.get_feature!(feature.id) == feature
    end

    test "create_feature/1 with valid data creates a feature" do
      assert {:ok, %Feature{} = feature} = Admin.create_feature(@valid_attrs)
    end

    test "create_feature/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_feature(@invalid_attrs)
    end

    test "update_feature/2 with valid data updates the feature" do
      feature = feature_fixture()
      assert {:ok, feature} = Admin.update_feature(feature, @update_attrs)
      assert %Feature{} = feature
    end

    test "update_feature/2 with invalid data returns error changeset" do
      feature = feature_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_feature(feature, @invalid_attrs)
      assert feature == Admin.get_feature!(feature.id)
    end

    test "delete_feature/1 deletes the feature" do
      feature = feature_fixture()
      assert {:ok, %Feature{}} = Admin.delete_feature(feature)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_feature!(feature.id) end
    end

    test "change_feature/1 returns a feature changeset" do
      feature = feature_fixture()
      assert %Ecto.Changeset{} = Admin.change_feature(feature)
    end
  end

  describe "exits" do
    alias Mudverse.Admin.Exit

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def exit_fixture(attrs \\ %{}) do
      {:ok, exit} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_exit()

      exit
    end

    test "list_exits/0 returns all exits" do
      exit = exit_fixture()
      assert Admin.list_exits() == [exit]
    end

    test "get_exit!/1 returns the exit with given id" do
      exit = exit_fixture()
      assert Admin.get_exit!(exit.id) == exit
    end

    test "create_exit/1 with valid data creates a exit" do
      assert {:ok, %Exit{} = exit} = Admin.create_exit(@valid_attrs)
    end

    test "create_exit/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_exit(@invalid_attrs)
    end

    test "update_exit/2 with valid data updates the exit" do
      exit = exit_fixture()
      assert {:ok, exit} = Admin.update_exit(exit, @update_attrs)
      assert %Exit{} = exit
    end

    test "update_exit/2 with invalid data returns error changeset" do
      exit = exit_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_exit(exit, @invalid_attrs)
      assert exit == Admin.get_exit!(exit.id)
    end

    test "delete_exit/1 deletes the exit" do
      exit = exit_fixture()
      assert {:ok, %Exit{}} = Admin.delete_exit(exit)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_exit!(exit.id) end
    end

    test "change_exit/1 returns a exit changeset" do
      exit = exit_fixture()
      assert %Ecto.Changeset{} = Admin.change_exit(exit)
    end
  end

  describe "featurables" do
    alias Mudverse.Admin.Featurable

    @valid_attrs %{}
    @update_attrs %{}
    @invalid_attrs %{}

    def featurable_fixture(attrs \\ %{}) do
      {:ok, featurable} =
        attrs
        |> Enum.into(@valid_attrs)
        |> Admin.create_featurable()

      featurable
    end

    test "list_featurables/0 returns all featurables" do
      featurable = featurable_fixture()
      assert Admin.list_featurables() == [featurable]
    end

    test "get_featurable!/1 returns the featurable with given id" do
      featurable = featurable_fixture()
      assert Admin.get_featurable!(featurable.id) == featurable
    end

    test "create_featurable/1 with valid data creates a featurable" do
      assert {:ok, %Featurable{} = featurable} = Admin.create_featurable(@valid_attrs)
    end

    test "create_featurable/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Admin.create_featurable(@invalid_attrs)
    end

    test "update_featurable/2 with valid data updates the featurable" do
      featurable = featurable_fixture()
      assert {:ok, featurable} = Admin.update_featurable(featurable, @update_attrs)
      assert %Featurable{} = featurable
    end

    test "update_featurable/2 with invalid data returns error changeset" do
      featurable = featurable_fixture()
      assert {:error, %Ecto.Changeset{}} = Admin.update_featurable(featurable, @invalid_attrs)
      assert featurable == Admin.get_featurable!(featurable.id)
    end

    test "delete_featurable/1 deletes the featurable" do
      featurable = featurable_fixture()
      assert {:ok, %Featurable{}} = Admin.delete_featurable(featurable)
      assert_raise Ecto.NoResultsError, fn -> Admin.get_featurable!(featurable.id) end
    end

    test "change_featurable/1 returns a featurable changeset" do
      featurable = featurable_fixture()
      assert %Ecto.Changeset{} = Admin.change_featurable(featurable)
    end
  end
end
