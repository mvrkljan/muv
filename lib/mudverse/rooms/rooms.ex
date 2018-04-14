defmodule Mudverse.Rooms do
  @moduledoc """
  The Rooms context.
  """

  import Ecto.Query, warn: false
  alias Mudverse.Repo

  alias Mudverse.Rooms.Room

  @doc """
  Returns the list of rooms.

  ## Examples

      iex> list_rooms()
      [%Room{}, ...]

  """
  def list_rooms(tenant) do
    Repo.all(Room, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room.

  Raises `Ecto.NoResultsError` if the Room does not exist.

  ## Examples

      iex> get_room!(123)
      %Room{}

      iex> get_room!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room!(id, tenant) do
    Repo.get!(Room, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload([
        {:exits, [:names, :descriptions, :states, {:features, [:names, :descriptions, {:features, [:names, :descriptions]}]}]},
        {:features, [:names, :descriptions, :states, {:features, [:names, :descriptions, {:features, [:names, :descriptions, :features]}]}]},
        {:descriptions, [{:condition_sets, [{:condition_states, [:state]}]}]},
        {:states, [:allowed_states, :prerequisite_states, :following_states]},
        :names
      ])
  end

  @doc """
  Creates a room.

  ## Examples

      iex> create_room(%{field: value})
      {:ok, %Room{}}

      iex> create_room(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room(attrs, names, descriptions, tenant) do
    {:ok, nameable} = create_nameable(%{type: :room}, tenant)
    {:ok, describable} = create_describable(%{type: :room}, tenant)
    {:ok, featurable} = create_featurable(%{type: :room}, tenant)
    {:ok, stateable} = create_stateable(%{type: :room}, tenant)
    create_state(%{
      stateable: stateable,
      state_type: :room_default,
      reference: "default",
      active?: true
    }, [], tenant)
    names
    |> Enum.with_index()
    |> Enum.each(&(create_name(%{index: elem(&1, 1), text: elem(&1, 0), nameable: nameable}, tenant)))
    descriptions
    |> Enum.with_index()
    |> Enum.each(&(create_description(%{index: elem(&1, 1), body: elem(&1, 0), describable: describable}, tenant)))
    attrs =
      attrs
      |> Map.put(:nameable, nameable)
      |> Map.put(:describable, describable)
      |> Map.put(:featurable, featurable)
      |> Map.put(:stateable, stateable)

    %Room{}
    |> Room.insert_changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room.

  ## Examples

      iex> update_room(room, %{field: new_value})
      {:ok, %Room{}}

      iex> update_room(room, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room(%Room{} = room, attrs, tenant) do
    room
    |> Room.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Room.

  ## Examples

      iex> delete_room(room)
      {:ok, %Room{}}

      iex> delete_room(room)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room(%Room{} = room, tenant) do
    Repo.delete(room, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room changes.

  ## Examples

      iex> change_room(room)
      %Ecto.Changeset{source: %Room{}}

  """
  def change_room(%Room{} = room) do
    Room.changeset(room, %{})
  end

  alias Mudverse.Rooms.Description

  @doc """
  Returns the list of descriptions.

  ## Examples

      iex> list_descriptions()
      [%description{}, ...]

  """
  def list_descriptions(tenant) do
    Repo.all(Description, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single description.

  Raises `Ecto.NoResultsError` if the Description does not exist.

  ## Examples

      iex> get_description!(123)
      %Description{}

      iex> get_description!(456)
      ** (Ecto.NoResultsError)

  """
  def get_description!(id, tenant),
    do: Repo.get!(Description, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a description.

  ## Examples

      iex> create_description(%{field: value})
      {:ok, %Description{}}

      iex> create_description(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_description(attrs, tenant) do
    {:ok, conditionable} = create_conditionable(%{type: :description}, tenant)
    attrs =
      attrs
      |> Map.put(:conditionable, conditionable)

    %Description{}
    |> Description.insert_changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a description.

  ## Examples

      iex> update_description(description, %{field: new_value})
      {:ok, %Description{}}

      iex> update_description(description, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_description(%Description{} = description, attrs, tenant) do
    description
    |> Description.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Description.

  ## Examples

      iex> delete_description(description)
      {:ok, %Description{}}

      iex> delete_description(description)
      {:error, %Ecto.Changeset{}}

  """
  def delete_description(%Description{} = description, tenant) do
    Repo.delete(description, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking description changes.

  ## Examples

      iex> change_description(description)
      %Ecto.Changeset{source: %Description{}}

  """
  def change_description(%Description{} = description) do
    Description.changeset(description, %{})
  end

  alias Mudverse.Rooms.Feature

  @doc """
  Returns the list of features.

  ## Examples

      iex> list_features()
      [%Feature{}, ...]

  """
  def list_features(tenant) do
    Repo.all(Feature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature.

  Raises `Ecto.NoResultsError` if the Feature does not exist.

  ## Examples

      iex> get_feature!(123)
      %Feature{}

      iex> get_feature!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature!(id, tenant),
    do: Repo.get!(Feature, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature.

  ## Examples

      iex> create_feature(%{field: value})
      {:ok, %Feature{}}

      iex> create_feature(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature(attrs, names, descriptions, tenant) do
    {:ok, nameable} = create_nameable(%{type: :feature}, tenant)
    {:ok, describable} = create_describable(%{type: :feature}, tenant)
    {:ok, featurable} = create_featurable(%{type: :feature}, tenant)
    {:ok, stateable} = create_stateable(%{type: :feature}, tenant)
    create_state(%{
      stateable: stateable,
      state_type: :feature_default,
      reference: "default",
      active?: true
    }, [], tenant)
    names
    |> Enum.with_index()
    |> Enum.each(&(create_name(%{index: elem(&1, 1), text: elem(&1, 0), nameable: nameable}, tenant)))
    descriptions
    |> Enum.with_index()
    |> Enum.each(&(create_description(%{index: elem(&1, 1), body: elem(&1, 0), describable: describable}, tenant)))
    attrs =
      attrs
      |> Map.put(:nameable, nameable)
      |> Map.put(:describable, describable)
      |> Map.put(:featurable, featurable)
      |> Map.put(:stateable, stateable)
    %Feature{}
    |> Feature.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature.

  ## Examples

      iex> update_feature(feature, %{field: new_value})
      {:ok, %Feature{}}

      iex> update_feature(feature, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature(%Feature{} = feature, attrs, tenant) do
    feature
    |> Feature.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Feature.

  ## Examples

      iex> delete_feature(feature)
      {:ok, %Feature{}}

      iex> delete_feature(feature)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature(%Feature{} = feature, tenant) do
    Repo.delete(feature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature changes.

  ## Examples

      iex> change_feature(feature)
      %Ecto.Changeset{source: %Feature{}}

  """
  def change_feature(%Feature{} = feature) do
    Feature.changeset(feature, %{})
  end

  alias Mudverse.Rooms.Exit

  @doc """
  Returns the list of exits.

  ## Examples

      iex> list_exits()
      [%Exit{}, ...]

  """
  def list_exits(tenant) do
    Repo.all(Exit, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit.

  Raises `Ecto.NoResultsError` if the Exit does not exist.

  ## Examples

      iex> get_exit!(123)
      %Exit{}

      iex> get_exit!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit!(id, tenant),
    do: Repo.get!(Exit, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit.

  ## Examples

      iex> create_exit(%{field: value})
      {:ok, %Exit{}}

      iex> create_exit(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit(attrs, names, descriptions, tenant) do
    {:ok, nameable} = create_nameable(%{type: :exit}, tenant)
    {:ok, describable} = create_describable(%{type: :exit}, tenant)
    {:ok, featurable} = create_featurable(%{type: :exit}, tenant)
    {:ok, stateable} = create_stateable(%{type: :exit}, tenant)
    create_state(%{
      stateable: stateable,
      state_type: :exit_open,
      reference: "open"
    }, [], tenant)
    create_state(%{
      stateable: stateable,
      state_type: :exit_closed,
      reference: "closed",
      active?: true
    }, [], tenant)
    names
    |> Enum.with_index()
    |> Enum.each(&(create_name(%{index: elem(&1, 1), text: elem(&1, 0), nameable: nameable}, tenant)))
    descriptions
    |> Enum.with_index()
    |> Enum.each(&(create_description(%{index: elem(&1, 1), body: elem(&1, 0), describable: describable}, tenant)))
    attrs =
      attrs
      |> Map.put(:nameable, nameable)
      |> Map.put(:describable, describable)
      |> Map.put(:featurable, featurable)
      |> Map.put(:stateable, stateable)
    %Exit{}
    |> Exit.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit.

  ## Examples

      iex> update_exit(exit, %{field: new_value})
      {:ok, %Exit{}}

      iex> update_exit(exit, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit(%Exit{} = exit, attrs, tenant) do
    exit
    |> Exit.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Exit.

  ## Examples

      iex> delete_exit(exit)
      {:ok, %Exit{}}

      iex> delete_exit(exit)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit(%Exit{} = exit, tenant) do
    Repo.delete(exit, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit changes.

  ## Examples

      iex> change_exit(exit)
      %Ecto.Changeset{source: %Exit{}}

  """
  def change_exit(%Exit{} = exit) do
    Exit.changeset(exit, %{})
  end

  alias Mudverse.Rooms.Name

  @doc """
  Returns the list of names.

  ## Examples

      iex> list_names()
      [%Name{}, ...]

  """
  def list_names(tenant) do
    Repo.all(Name, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single name.

  Raises `Ecto.NoResultsError` if the Name does not exist.

  ## Examples

      iex> get_name!(123)
      %Name{}

      iex> get_name!(456)
      ** (Ecto.NoResultsError)

  """
  def get_name!(id, tenant),
    do: Repo.get!(Name, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a name.

  ## Examples

      iex> create_name(%{field: value})
      {:ok, %Name{}}

      iex> create_name(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_name(attrs, tenant) do
    %Name{}
    |> Name.insert_changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a name.

  ## Examples

      iex> update_name(name, %{field: new_value})
      {:ok, %Name{}}

      iex> update_name(name, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_name(%Name{} = name, attrs, tenant) do
    name
    |> Name.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Name.

  ## Examples

      iex> delete_name(name)
      {:ok, %Name{}}

      iex> delete_name(name)
      {:error, %Ecto.Changeset{}}

  """
  def delete_name(%Name{} = name, tenant) do
    Repo.delete(name, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking name changes.

  ## Examples

      iex> change_name(name)
      %Ecto.Changeset{source: %Name{}}

  """
  def change_name(%Name{} = name) do
    Name.changeset(name, %{})
  end

  alias Mudverse.Rooms.State

  @doc """
  Returns the list of states.

  ## Examples

      iex> list_states()
      [%State{}, ...]

  """
  def list_states(tenant) do
    Repo.all(State, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state.

  Raises `Ecto.NoResultsError` if the State does not exist.

  ## Examples

      iex> get_state!(123)
      %State{}

      iex> get_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state!(id, tenant),
    do: Repo.get!(State, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state.

  ## Examples

      iex> create_state(%{field: value})
      {:ok, %State{}}

      iex> create_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state(attrs, descriptions, tenant) do
    [:standard, :room_default]
    {:ok, conditionable} = create_conditionable(%{type: :state}, tenant)
    {:ok, describable} = create_describable(%{type: :state}, tenant)
    descriptions
    |> Enum.with_index()
    |> Enum.each(&(create_description(%{index: elem(&1, 1), body: elem(&1, 0), describable: describable}, tenant)))
    attrs =
      attrs
      |> Map.put(:conditionable, conditionable)
      |> Map.put(:describable, describable)

    %State{}
    |> State.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state.

  ## Examples

      iex> update_state(state, %{field: new_value})
      {:ok, %State{}}

      iex> update_state(state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state(%State{} = state, attrs, tenant) do
    state
    |> State.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a State.

  ## Examples

      iex> delete_state(state)
      {:ok, %State{}}

      iex> delete_state(state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state(%State{} = state, tenant) do
    Repo.delete(state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state changes.

  ## Examples

      iex> change_state(state)
      %Ecto.Changeset{source: %State{}}

  """
  def change_state(%State{} = state) do
    State.changeset(state, %{})
  end

  alias Mudverse.Rooms.StateTrigger

  @doc """
  Returns the list of state_triggers.

  ## Examples

      iex> list_state_triggers()
      [%StateTrigger{}, ...]

  """
  def list_state_triggers(tenant) do
    Repo.all(StateTrigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state_trigger.

  Raises `Ecto.NoResultsError` if the State trigger does not exist.

  ## Examples

      iex> get_state_trigger!(123)
      %StateTrigger{}

      iex> get_state_trigger!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state_trigger!(id, tenant),
    do: Repo.get!(StateTrigger, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state_trigger.

  ## Examples

      iex> create_state_trigger(%{field: value})
      {:ok, %StateTrigger{}}

      iex> create_state_trigger(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state_trigger(attrs, tenant) do
    %StateTrigger{}
    |> StateTrigger.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state_trigger.

  ## Examples

      iex> update_state_trigger(state_trigger, %{field: new_value})
      {:ok, %StateTrigger{}}

      iex> update_state_trigger(state_trigger, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state_trigger(%StateTrigger{} = state_trigger, attrs, tenant) do
    state_trigger
    |> StateTrigger.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a StateTrigger.

  ## Examples

      iex> delete_state_trigger(state_trigger)
      {:ok, %StateTrigger{}}

      iex> delete_state_trigger(state_trigger)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state_trigger(%StateTrigger{} = state_trigger, tenant) do
    Repo.delete(state_trigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state_trigger changes.

  ## Examples

      iex> change_state_trigger(state_trigger)
      %Ecto.Changeset{source: %StateTrigger{}}

  """
  def change_state_trigger(%StateTrigger{} = state_trigger) do
    StateTrigger.changeset(state_trigger, %{})
  end

  alias Mudverse.Rooms.CommandStateTrigger

  @doc """
  Returns the list of command_state_triggers.

  ## Examples

      iex> list_command_state_triggers()
      [%CommandStateTrigger{}, ...]

  """
  def list_command_state_triggers(tenant) do
    Repo.all(CommandStateTrigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single command_state_trigger.

  Raises `Ecto.NoResultsError` if the Command state trigger does not exist.

  ## Examples

      iex> get_command_state_trigger!(123)
      %CommandStateTrigger{}

      iex> get_command_state_trigger!(456)
      ** (Ecto.NoResultsError)

  """
  def get_command_state_trigger!(id, tenant),
    do: Repo.get!(CommandStateTrigger, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a command_state_trigger.

  ## Examples

      iex> create_command_state_trigger(%{field: value})
      {:ok, %CommandStateTrigger{}}

      iex> create_command_state_trigger(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_command_state_trigger(attrs, tenant) do
    %CommandStateTrigger{}
    |> CommandStateTrigger.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a command_state_trigger.

  ## Examples

      iex> update_command_state_trigger(command_state_trigger, %{field: new_value})
      {:ok, %CommandStateTrigger{}}

      iex> update_command_state_trigger(command_state_trigger, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_command_state_trigger(%CommandStateTrigger{} = command_state_trigger, attrs, tenant) do
    command_state_trigger
    |> CommandStateTrigger.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a CommandStateTrigger.

  ## Examples

      iex> delete_command_state_trigger(command_state_trigger)
      {:ok, %CommandStateTrigger{}}

      iex> delete_command_state_trigger(command_state_trigger)
      {:error, %Ecto.Changeset{}}

  """
  def delete_command_state_trigger(%CommandStateTrigger{} = command_state_trigger, tenant) do
    Repo.delete(command_state_trigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking command_state_trigger changes.

  ## Examples

      iex> change_command_state_trigger(command_state_trigger)
      %Ecto.Changeset{source: %CommandStateTrigger{}}

  """
  def change_command_state_trigger(%CommandStateTrigger{} = command_state_trigger) do
    CommandStateTrigger.changeset(command_state_trigger, %{})
  end

  alias Mudverse.Rooms.StateStateTrigger

  @doc """
  Returns the list of state_state_triggers.

  ## Examples

      iex> list_state_state_triggers()
      [%StateStateTrigger{}, ...]

  """
  def list_state_state_triggers(tenant) do
    Repo.all(StateStateTrigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state_state_trigger.

  Raises `Ecto.NoResultsError` if the State state trigger does not exist.

  ## Examples

      iex> get_state_state_trigger!(123)
      %StateStateTrigger{}

      iex> get_state_state_trigger!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state_state_trigger!(id, tenant),
    do: Repo.get!(StateStateTrigger, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state_state_trigger.

  ## Examples

      iex> create_state_state_trigger(%{field: value})
      {:ok, %StateStateTrigger{}}

      iex> create_state_state_trigger(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state_state_trigger(attrs, tenant) do
    %StateStateTrigger{}
    |> StateStateTrigger.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state_state_trigger.

  ## Examples

      iex> update_state_state_trigger(state_state_trigger, %{field: new_value})
      {:ok, %StateStateTrigger{}}

      iex> update_state_state_trigger(state_state_trigger, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state_state_trigger(%StateStateTrigger{} = state_state_trigger, attrs, tenant) do
    state_state_trigger
    |> StateStateTrigger.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a StateStateTrigger.

  ## Examples

      iex> delete_state_state_trigger(state_state_trigger)
      {:ok, %StateStateTrigger{}}

      iex> delete_state_state_trigger(state_state_trigger)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state_state_trigger(%StateStateTrigger{} = state_state_trigger, tenant) do
    Repo.delete(state_state_trigger, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state_state_trigger changes.

  ## Examples

      iex> change_state_state_trigger(state_state_trigger)
      %Ecto.Changeset{source: %StateStateTrigger{}}

  """
  def change_state_state_trigger(%StateStateTrigger{} = state_state_trigger) do
    StateStateTrigger.changeset(state_state_trigger, %{})
  end

  alias Mudverse.Rooms.Describable

  @doc """
  Returns the list of describables.

  ## Examples

      iex> list_describables()
      [%Describable{}, ...]

  """
  def list_describables(tenant) do
    Repo.all(Describable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single describable.

  Raises `Ecto.NoResultsError` if the Describable does not exist.

  ## Examples

      iex> get_describable!(123)
      %Describable{}

      iex> get_describable!(456)
      ** (Ecto.NoResultsError)

  """
  def get_describable!(id, tenant),
    do: Repo.get!(Describable, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a describable.

  ## Examples

      iex> create_describable(%{field: value})
      {:ok, %Describable{}}

      iex> create_describable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_describable(attrs, tenant) do
    %Describable{}
    |> Describable.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a describable.

  ## Examples

      iex> update_describable(describable, %{field: new_value})
      {:ok, %Describable{}}

      iex> update_describable(describable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_describable(%Describable{} = describable, attrs, tenant) do
    describable
    |> Describable.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Describable.

  ## Examples

      iex> delete_describable(describable)
      {:ok, %Describable{}}

      iex> delete_describable(describable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_describable(%Describable{} = describable, tenant) do
    Repo.delete(describable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking describable changes.

  ## Examples

      iex> change_describable(describable)
      %Ecto.Changeset{source: %Describable{}}

  """
  def change_describable(%Describable{} = describable) do
    Describable.changeset(describable, %{})
  end

  alias Mudverse.Rooms.Nameable

  @doc """
  Returns the list of nameables.

  ## Examples

      iex> list_nameables()
      [%Nameable{}, ...]

  """
  def list_nameables(tenant) do
    Repo.all(Nameable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single nameable.

  Raises `Ecto.NoResultsError` if the Nameable does not exist.

  ## Examples

      iex> get_nameable!(123)
      %Nameable{}

      iex> get_nameable!(456)
      ** (Ecto.NoResultsError)

  """
  def get_nameable!(id, tenant),
    do: Repo.get!(Nameable, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a nameable.

  ## Examples

      iex> create_nameable(%{field: value})
      {:ok, %Nameable{}}

      iex> create_nameable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_nameable(attrs, tenant) do
    %Nameable{}
    |> Nameable.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a nameable.

  ## Examples

      iex> update_nameable(nameable, %{field: new_value})
      {:ok, %Nameable{}}

      iex> update_nameable(nameable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_nameable(%Nameable{} = nameable, attrs, tenant) do
    nameable
    |> Nameable.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Nameable.

  ## Examples

      iex> delete_nameable(nameable)
      {:ok, %Nameable{}}

      iex> delete_nameable(nameable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_nameable(%Nameable{} = nameable, tenant) do
    Repo.delete(nameable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking nameable changes.

  ## Examples

      iex> change_nameable(nameable)
      %Ecto.Changeset{source: %Nameable{}}

  """
  def change_nameable(%Nameable{} = nameable) do
    Nameable.changeset(nameable, %{})
  end

  alias Mudverse.Rooms.Featurable

  @doc """
  Returns the list of featurables.

  ## Examples

      iex> list_featurables()
      [%Featurable{}, ...]

  """
  def list_featurables(tenant) do
    Repo.all(Featurable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single featurable.

  Raises `Ecto.NoResultsError` if the Featurable does not exist.

  ## Examples

      iex> get_featurable!(123)
      %Featurable{}

      iex> get_featurable!(456)
      ** (Ecto.NoResultsError)

  """
  def get_featurable!(id, tenant),
    do: Repo.get!(Featurable, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a featurable.

  ## Examples

      iex> create_featurable(%{field: value})
      {:ok, %Featurable{}}

      iex> create_featurable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_featurable(attrs, tenant) do
    %Featurable{}
    |> Featurable.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a featurable.

  ## Examples

      iex> update_featurable(featurable, %{field: new_value})
      {:ok, %Featurable{}}

      iex> update_featurable(featurable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_featurable(%Featurable{} = featurable, attrs, tenant) do
    featurable
    |> Featurable.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Featurable.

  ## Examples

      iex> delete_featurable(featurable)
      {:ok, %Featurable{}}

      iex> delete_featurable(featurable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_featurable(%Featurable{} = featurable, tenant) do
    Repo.delete(featurable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking featurable changes.

  ## Examples

      iex> change_featurable(featurable)
      %Ecto.Changeset{source: %Featurable{}}

  """
  def change_featurable(%Featurable{} = featurable) do
    Featurable.changeset(featurable, %{})
  end

  alias Mudverse.Rooms.Stateable

  @doc """
  Returns the list of stateable.

  ## Examples

      iex> list_stateable()
      [%Stateable{}, ...]

  """
  def list_stateable(tenant) do
    Repo.all(Stateable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single stateable.

  Raises `Ecto.NoResultsError` if the Stateable does not exist.

  ## Examples

      iex> get_stateable!(123)
      %Stateable{}

      iex> get_stateable!(456)
      ** (Ecto.NoResultsError)

  """
  def get_stateable!(id, tenant),
    do: Repo.get!(Stateable, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a stateable.

  ## Examples

      iex> create_stateable(%{field: value})
      {:ok, %Stateable{}}

      iex> create_stateable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_stateable(attrs, tenant) do
    %Stateable{}
    |> Stateable.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a stateable.

  ## Examples

      iex> update_stateable(stateable, %{field: new_value})
      {:ok, %Stateable{}}

      iex> update_stateable(stateable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_stateable(%Stateable{} = stateable, attrs, tenant) do
    stateable
    |> Stateable.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Stateable.

  ## Examples

      iex> delete_stateable(stateable)
      {:ok, %Stateable{}}

      iex> delete_stateable(stateable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_stateable(%Stateable{} = stateable, tenant) do
    Repo.delete(stateable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking stateable changes.

  ## Examples

      iex> change_stateable(stateable)
      %Ecto.Changeset{source: %Stateable{}}

  """
  def change_stateable(%Stateable{} = stateable) do
    Stateable.changeset(stateable, %{})
  end

  alias Mudverse.Rooms.Conditionable

  @doc """
  Returns the list of conditionable.

  ## Examples

      iex> list_conditionable()
      [%Conditionable{}, ...]

  """
  def list_conditionable(tenant) do
    Repo.all(Conditionable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single conditionable.

  Raises `Ecto.NoResultsError` if the Conditionable does not exist.

  ## Examples

      iex> get_conditionable!(123)
      %Conditionable{}

      iex> get_conditionable!(456)
      ** (Ecto.NoResultsError)

  """
  def get_conditionable!(id, tenant),
    do: Repo.get!(Conditionable, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a conditionable.

  ## Examples

      iex> create_conditionable(%{field: value})
      {:ok, %Conditionable{}}

      iex> create_conditionable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_conditionable(attrs, tenant) do
    %Conditionable{}
    |> Conditionable.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a conditionable.

  ## Examples

      iex> update_conditionable(conditionable, %{field: new_value})
      {:ok, %Conditionable{}}

      iex> update_conditionable(conditionable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_conditionable(%Conditionable{} = conditionable, attrs, tenant) do
    conditionable
    |> Conditionable.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Conditionable.

  ## Examples

      iex> delete_conditionable(conditionable)
      {:ok, %Conditionable{}}

      iex> delete_conditionable(conditionable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_conditionable(%Conditionable{} = conditionable, tenant) do
    Repo.delete(conditionable, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking conditionable changes.

  ## Examples

      iex> change_conditionable(conditionable)
      %Ecto.Changeset{source: %Conditionable{}}

  """
  def change_conditionable(%Conditionable{} = conditionable) do
    Conditionable.changeset(conditionable, %{})
  end

  alias Mudverse.Rooms.Region

  @doc """
  Returns the list of regions.

  ## Examples

      iex> list_regions()
      [%Region{}, ...]

  """
  def list_regions(tenant) do
    Repo.all(Region, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single region.

  Raises `Ecto.NoResultsError` if the Region does not exist.

  ## Examples

      iex> get_region!(123)
      %Region{}

      iex> get_region!(456)
      ** (Ecto.NoResultsError)

  """
  def get_region!(id, tenant),
    do: Repo.get!(Region, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a region.

  ## Examples

      iex> create_region(%{field: value})
      {:ok, %Region{}}

      iex> create_region(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_region(attrs, tenant) do
    {:ok, nameable} = create_nameable(%{type: :region}, tenant)
    {:ok, describable} = create_describable(%{type: :region}, tenant)
    {:ok, stateable} = create_stateable(%{type: :region}, tenant)
    attrs =
      attrs
      |> Map.put(:nameable, nameable)
      |> Map.put(:describable, describable)
      |> Map.put(:stateable, stateable)
    %Region{}
    |> Region.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a region.

  ## Examples

      iex> update_region(region, %{field: new_value})
      {:ok, %Region{}}

      iex> update_region(region, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_region(%Region{} = region, attrs, tenant) do
    region
    |> Region.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Region.

  ## Examples

      iex> delete_region(region)
      {:ok, %Region{}}

      iex> delete_region(region)
      {:error, %Ecto.Changeset{}}

  """
  def delete_region(%Region{} = region, tenant) do
    Repo.delete(region, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking region changes.

  ## Examples

      iex> change_region(region)
      %Ecto.Changeset{source: %Region{}}

  """
  def change_region(%Region{} = region) do
    Region.changeset(region, %{})
  end

  alias Mudverse.Rooms.ConditionState

  @doc """
  Returns the list of condition_states.

  ## Examples

      iex> list_condition_states()
      [%ConditionState{}, ...]

  """
  def list_condition_states(tenant) do
    Repo.all(ConditionState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single condition_state.

  Raises `Ecto.NoResultsError` if the Condition state does not exist.

  ## Examples

      iex> get_condition_state!(123)
      %ConditionState{}

      iex> get_condition_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_condition_state!(id, tenant),
    do: Repo.get!(ConditionState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a condition_state.

  ## Examples

      iex> create_condition_state(%{field: value})
      {:ok, %ConditionState{}}

      iex> create_condition_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_condition_state(attrs, tenant) do
    %ConditionState{}
    |> ConditionState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a condition_state.

  ## Examples

      iex> update_condition_state(condition_state, %{field: new_value})
      {:ok, %ConditionState{}}

      iex> update_condition_state(condition_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_condition_state(%ConditionState{} = condition_state, attrs, tenant) do
    condition_state
    |> ConditionState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ConditionState.

  ## Examples

      iex> delete_condition_state(condition_state)
      {:ok, %ConditionState{}}

      iex> delete_condition_state(condition_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_condition_state(%ConditionState{} = condition_state, tenant) do
    Repo.delete(condition_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking condition_state changes.

  ## Examples

      iex> change_condition_state(condition_state)
      %Ecto.Changeset{source: %ConditionState{}}

  """
  def change_condition_state(%ConditionState{} = condition_state) do
    ConditionState.changeset(condition_state, %{})
  end

  alias Mudverse.Rooms.ConditionSet

  @doc """
  Returns the list of condition_sets.

  ## Examples

      iex> list_condition_sets()
      [%ConditionSet{}, ...]

  """
  def list_condition_sets(tenant) do
    Repo.all(ConditionSet, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single condition_set.

  Raises `Ecto.NoResultsError` if the Condition set does not exist.

  ## Examples

      iex> get_condition_set!(123)
      %ConditionSet{}

      iex> get_condition_set!(456)
      ** (Ecto.NoResultsError)

  """
  def get_condition_set!(id, tenant),
    do: Repo.get!(ConditionSet, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a condition_set.

  ## Examples

      iex> create_condition_set(%{field: value})
      {:ok, %ConditionSet{}}

      iex> create_condition_set(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_condition_set(attrs, tenant) do
    %ConditionSet{}
    |> ConditionSet.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a condition_set.

  ## Examples

      iex> update_condition_set(condition_set, %{field: new_value})
      {:ok, %ConditionSet{}}

      iex> update_condition_set(condition_set, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_condition_set(%ConditionSet{} = condition_set, attrs, tenant) do
    condition_set
    |> ConditionSet.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ConditionSet.

  ## Examples

      iex> delete_condition_set(condition_set)
      {:ok, %ConditionSet{}}

      iex> delete_condition_set(condition_set)
      {:error, %Ecto.Changeset{}}

  """
  def delete_condition_set(%ConditionSet{} = condition_set, tenant) do
    Repo.delete(condition_set, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking condition_set changes.

  ## Examples

      iex> change_condition_set(condition_set)
      %Ecto.Changeset{source: %ConditionSet{}}

  """
  def change_condition_set(%ConditionSet{} = condition_set) do
    ConditionSet.changeset(condition_set, %{})
  end
end
