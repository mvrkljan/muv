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
        {:exits, [:names, :descriptions, {:features, [:names, :descriptions, {:features, [:names, :descriptions]}]}]},
        {:features, [:names, :descriptions, {:features, [:names, :descriptions, {:features, [:names, :descriptions, :features]}]}]},
        :descriptions,
        :states,
        :active_states,
        :titles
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
  def create_room(attrs, tenant) do
    %Room{}
    |> Room.changeset(attrs)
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
    %Description{}
    |> Description.changeset(attrs)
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
  def create_feature(attrs, tenant) do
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
  def create_exit(attrs, tenant) do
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

  alias Mudverse.Rooms.RoomDescription

  @doc """
  Returns the list of rooms_descriptions.

  ## Examples

      iex> list_rooms_descriptions()
      [%RoomDescription{}, ...]

  """
  def list_rooms_descriptions(tenant) do
    Repo.all(RoomDescription, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room_description.

  Raises `Ecto.NoResultsError` if the Room description does not exist.

  ## Examples

      iex> get_room_description!(123)
      %RoomDescription{}

      iex> get_room_description!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room_description!(id, tenant),
    do: Repo.get!(RoomDescription, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a room_description.

  ## Examples

      iex> create_room_description(%{field: value})
      {:ok, %RoomDescription{}}

      iex> create_room_description(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room_description(attrs, tenant) do
    %RoomDescription{}
    |> RoomDescription.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room_description.

  ## Examples

      iex> update_room_description(room_description, %{field: new_value})
      {:ok, %RoomDescription{}}

      iex> update_room_description(room_description, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room_description(%RoomDescription{} = room_description, attrs, tenant) do
    room_description
    |> RoomDescription.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a RoomDescription.

  ## Examples

      iex> delete_room_description(room_description)
      {:ok, %RoomDescription{}}

      iex> delete_room_description(room_description)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room_description(%RoomDescription{} = room_description, tenant) do
    Repo.delete(room_description, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room_description changes.

  ## Examples

      iex> change_room_description(room_description)
      %Ecto.Changeset{source: %RoomDescription{}}

  """
  def change_room_description(%RoomDescription{} = room_description) do
    RoomDescription.changeset(room_description, %{})
  end

  alias Mudverse.Rooms.ExitDescription

  @doc """
  Returns the list of exits_descriptions.

  ## Examples

      iex> list_exits_descriptions()
      [%ExitDescription{}, ...]

  """
  def list_exits_descriptions(tenant) do
    Repo.all(ExitDescription, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit_description.

  Raises `Ecto.NoResultsError` if the Exit description does not exist.

  ## Examples

      iex> get_exit_description!(123)
      %ExitDescription{}

      iex> get_exit_description!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit_description!(id, tenant),
    do: Repo.get!(ExitDescription, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit_description.

  ## Examples

      iex> create_exit_description(%{field: value})
      {:ok, %ExitDescription{}}

      iex> create_exit_description(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit_description(attrs, tenant) do
    %ExitDescription{}
    |> ExitDescription.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit_description.

  ## Examples

      iex> update_exit_description(exit_description, %{field: new_value})
      {:ok, %ExitDescription{}}

      iex> update_exit_description(exit_description, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit_description(%ExitDescription{} = exit_description, attrs, tenant) do
    exit_description
    |> ExitDescription.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ExitDescription.

  ## Examples

      iex> delete_exit_description(exit_description)
      {:ok, %ExitDescription{}}

      iex> delete_exit_description(exit_description)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit_description(%ExitDescription{} = exit_description, tenant) do
    Repo.delete(exit_description, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit_description changes.

  ## Examples

      iex> change_exit_description(exit_description)
      %Ecto.Changeset{source: %ExitDescription{}}

  """
  def change_exit_description(%ExitDescription{} = exit_description) do
    ExitDescription.changeset(exit_description, %{})
  end

  alias Mudverse.Rooms.FeatureDescription

  @doc """
  Returns the list of features_descriptions.

  ## Examples

      iex> list_features_descriptions()
      [%FeatureDescription{}, ...]

  """
  def list_features_descriptions(tenant) do
    Repo.all(FeatureDescription, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature_description.

  Raises `Ecto.NoResultsError` if the Feature description does not exist.

  ## Examples

      iex> get_feature_description!(123)
      %FeatureDescription{}

      iex> get_feature_description!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature_description!(id, tenant),
    do: Repo.get!(FeatureDescription, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature_description.

  ## Examples

      iex> create_feature_description(%{field: value})
      {:ok, %FeatureDescription{}}

      iex> create_feature_description(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature_description(attrs, tenant) do
    %FeatureDescription{}
    |> FeatureDescription.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature_description.

  ## Examples

      iex> update_feature_description(feature_description, %{field: new_value})
      {:ok, %FeatureDescription{}}

      iex> update_feature_description(feature_description, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature_description(%FeatureDescription{} = feature_description, attrs, tenant) do
    feature_description
    |> FeatureDescription.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a FeatureDescription.

  ## Examples

      iex> delete_feature_description(feature_description)
      {:ok, %FeatureDescription{}}

      iex> delete_feature_description(feature_description)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature_description(%FeatureDescription{} = feature_description, tenant) do
    Repo.delete(feature_description, tenant)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature_description changes.

  ## Examples

      iex> change_feature_description(feature_description)
      %Ecto.Changeset{source: %FeatureDescription{}}

  """
  def change_feature_description(%FeatureDescription{} = feature_description) do
    FeatureDescription.changeset(feature_description, %{})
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
    |> Name.changeset(attrs)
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

  alias Mudverse.Rooms.RoomFeature

  @doc """
  Returns the list of rooms_features.

  ## Examples

      iex> list_rooms_features()
      [%RoomFeature{}, ...]

  """
  def list_rooms_features(tenant) do
    Repo.all(RoomFeature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room_feature.

  Raises `Ecto.NoResultsError` if the Room feature does not exist.

  ## Examples

      iex> get_room_feature!(123)
      %RoomFeature{}

      iex> get_room_feature!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room_feature!(id, tenant),
    do: Repo.get!(RoomFeature, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a room_feature.

  ## Examples

      iex> create_room_feature(%{field: value})
      {:ok, %RoomFeature{}}

      iex> create_room_feature(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room_feature(attrs, tenant) do
    %RoomFeature{}
    |> RoomFeature.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room_feature.

  ## Examples

      iex> update_room_feature(room_feature, %{field: new_value})
      {:ok, %RoomFeature{}}

      iex> update_room_feature(room_feature, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room_feature(%RoomFeature{} = room_feature, attrs, tenant) do
    room_feature
    |> RoomFeature.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a RoomFeature.

  ## Examples

      iex> delete_room_feature(room_feature)
      {:ok, %RoomFeature{}}

      iex> delete_room_feature(room_feature)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room_feature(%RoomFeature{} = room_feature, tenant) do
    Repo.delete(room_feature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room_feature changes.

  ## Examples

      iex> change_room_feature(room_feature)
      %Ecto.Changeset{source: %RoomFeature{}}

  """
  def change_room_feature(%RoomFeature{} = room_feature) do
    RoomFeature.changeset(room_feature, %{})
  end

  alias Mudverse.Rooms.FeatureFeature

  @doc """
  Returns the list of features_features.

  ## Examples

      iex> list_features_features()
      [%FeatureFeature{}, ...]

  """
  def list_features_features(tenant) do
    Repo.all(FeatureFeature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature_feature.

  Raises `Ecto.NoResultsError` if the Feature feature does not exist.

  ## Examples

      iex> get_feature_feature!(123)
      %FeatureFeature{}

      iex> get_feature_feature!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature_feature!(id, tenant),
    do: Repo.get!(FeatureFeature, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature_feature.

  ## Examples

      iex> create_feature_feature(%{field: value})
      {:ok, %FeatureFeature{}}

      iex> create_feature_feature(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature_feature(attrs, tenant) do
    %FeatureFeature{}
    |> FeatureFeature.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature_feature.

  ## Examples

      iex> update_feature_feature(feature_feature, %{field: new_value})
      {:ok, %FeatureFeature{}}

      iex> update_feature_feature(feature_feature, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature_feature(%FeatureFeature{} = feature_feature, attrs, tenant) do
    feature_feature
    |> FeatureFeature.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a FeatureFeature.

  ## Examples

      iex> delete_feature_feature(feature_feature)
      {:ok, %FeatureFeature{}}

      iex> delete_feature_feature(feature_feature)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature_feature(%FeatureFeature{} = feature_feature, tenant) do
    Repo.delete(feature_feature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature_feature changes.

  ## Examples

      iex> change_feature_feature(feature_feature)
      %Ecto.Changeset{source: %FeatureFeature{}}

  """
  def change_feature_feature(%FeatureFeature{} = feature_feature) do
    FeatureFeature.changeset(feature_feature, %{})
  end

  alias Mudverse.Rooms.RoomTitle

  @doc """
  Returns the list of rooms_titles.

  ## Examples

      iex> list_rooms_titles()
      [%RoomTitle{}, ...]

  """
  def list_rooms_titles(tenant) do
    Repo.all(RoomTitle, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room_title.

  Raises `Ecto.NoResultsError` if the Room title does not exist.

  ## Examples

      iex> get_room_title!(123)
      %RoomTitle{}

      iex> get_room_title!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room_title!(id, tenant),
    do: Repo.get!(RoomTitle, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a room_title.

  ## Examples

      iex> create_room_title(%{field: value})
      {:ok, %RoomTitle{}}

      iex> create_room_title(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room_title(attrs, tenant) do
    %RoomTitle{}
    |> RoomTitle.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room_title.

  ## Examples

      iex> update_room_title(room_title, %{field: new_value})
      {:ok, %RoomTitle{}}

      iex> update_room_title(room_title, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room_title(%RoomTitle{} = room_title, attrs, tenant) do
    room_title
    |> RoomTitle.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a RoomTitle.

  ## Examples

      iex> delete_room_title(room_title)
      {:ok, %RoomTitle{}}

      iex> delete_room_title(room_title)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room_title(%RoomTitle{} = room_title, tenant) do
    Repo.delete(room_title, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room_title changes.

  ## Examples

      iex> change_room_title(room_title)
      %Ecto.Changeset{source: %RoomTitle{}}

  """
  def change_room_title(%RoomTitle{} = room_title) do
    RoomTitle.changeset(room_title, %{})
  end

  alias Mudverse.Rooms.ExitName

  @doc """
  Returns the list of exits_names.

  ## Examples

      iex> list_exits_names()
      [%ExitName{}, ...]

  """
  def list_exits_names(tenant) do
    Repo.all(ExitName, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit_name.

  Raises `Ecto.NoResultsError` if the Exit name does not exist.

  ## Examples

      iex> get_exit_name!(123)
      %ExitName{}

      iex> get_exit_name!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit_name!(id, tenant),
    do: Repo.get!(ExitName, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit_name.

  ## Examples

      iex> create_exit_name(%{field: value})
      {:ok, %ExitName{}}

      iex> create_exit_name(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit_name(attrs, tenant) do
    %ExitName{}
    |> ExitName.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit_name.

  ## Examples

      iex> update_exit_name(exit_name, %{field: new_value})
      {:ok, %ExitName{}}

      iex> update_exit_name(exit_name, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit_name(%ExitName{} = exit_name, attrs, tenant) do
    exit_name
    |> ExitName.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ExitName.

  ## Examples

      iex> delete_exit_name(exit_name)
      {:ok, %ExitName{}}

      iex> delete_exit_name(exit_name)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit_name(%ExitName{} = exit_name, tenant) do
    Repo.delete(exit_name, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit_name changes.

  ## Examples

      iex> change_exit_name(exit_name)
      %Ecto.Changeset{source: %ExitName{}}

  """
  def change_exit_name(%ExitName{} = exit_name) do
    ExitName.changeset(exit_name, %{})
  end

  alias Mudverse.Rooms.FeatureName

  @doc """
  Returns the list of features_names.

  ## Examples

      iex> list_features_names()
      [%FeatureName{}, ...]

  """
  def list_features_names(tenant) do
    Repo.all(FeatureName, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature_name.

  Raises `Ecto.NoResultsError` if the Feature name does not exist.

  ## Examples

      iex> get_feature_name!(123)
      %FeatureName{}

      iex> get_feature_name!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature_name!(id, tenant),
    do: Repo.get!(FeatureName, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature_name.

  ## Examples

      iex> create_feature_name(%{field: value})
      {:ok, %FeatureName{}}

      iex> create_feature_name(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature_name(attrs, tenant) do
    %FeatureName{}
    |> FeatureName.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature_name.

  ## Examples

      iex> update_feature_name(feature_name, %{field: new_value})
      {:ok, %FeatureName{}}

      iex> update_feature_name(feature_name, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature_name(%FeatureName{} = feature_name, attrs, tenant) do
    feature_name
    |> FeatureName.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a FeatureName.

  ## Examples

      iex> delete_feature_name(feature_name)
      {:ok, %FeatureName{}}

      iex> delete_feature_name(feature_name)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature_name(%FeatureName{} = feature_name, tenant) do
    Repo.delete(feature_name, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature_name changes.

  ## Examples

      iex> change_feature_name(feature_name)
      %Ecto.Changeset{source: %FeatureName{}}

  """
  def change_feature_name(%FeatureName{} = feature_name) do
    FeatureName.changeset(feature_name, %{})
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
  def create_state(attrs, tenant) do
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

  alias Mudverse.Rooms.RoomState

  @doc """
  Returns the list of rooms_states.

  ## Examples

      iex> list_rooms_states()
      [%RoomState{}, ...]

  """
  def list_rooms_states(tenant) do
    Repo.all(RoomState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room_state.

  Raises `Ecto.NoResultsError` if the Room state does not exist.

  ## Examples

      iex> get_room_state!(123)
      %RoomState{}

      iex> get_room_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room_state!(id, tenant),
    do: Repo.get!(RoomState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a room_state.

  ## Examples

      iex> create_room_state(%{field: value})
      {:ok, %RoomState{}}

      iex> create_room_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room_state(attrs, tenant) do
    %RoomState{}
    |> RoomState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room_state.

  ## Examples

      iex> update_room_state(room_state, %{field: new_value})
      {:ok, %RoomState{}}

      iex> update_room_state(room_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room_state(%RoomState{} = room_state, attrs, tenant) do
    room_state
    |> RoomState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a RoomState.

  ## Examples

      iex> delete_room_state(room_state)
      {:ok, %RoomState{}}

      iex> delete_room_state(room_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room_state(%RoomState{} = room_state, tenant) do
    Repo.delete(room_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room_state changes.

  ## Examples

      iex> change_room_state(room_state)
      %Ecto.Changeset{source: %RoomState{}}

  """
  def change_room_state(%RoomState{} = room_state) do
    RoomState.changeset(room_state, %{})
  end

  alias Mudverse.Rooms.FeatureState

  @doc """
  Returns the list of features_states.

  ## Examples

      iex> list_features_states()
      [%FeatureState{}, ...]

  """
  def list_features_states(tenant) do
    Repo.all(FeatureState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature_state.

  Raises `Ecto.NoResultsError` if the Feature state does not exist.

  ## Examples

      iex> get_feature_state!(123)
      %FeatureState{}

      iex> get_feature_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature_state!(id, tenant),
    do: Repo.get!(FeatureState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature_state.

  ## Examples

      iex> create_feature_state(%{field: value})
      {:ok, %FeatureState{}}

      iex> create_feature_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature_state(attrs, tenant) do
    %FeatureState{}
    |> FeatureState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature_state.

  ## Examples

      iex> update_feature_state(feature_state, %{field: new_value})
      {:ok, %FeatureState{}}

      iex> update_feature_state(feature_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature_state(%FeatureState{} = feature_state, attrs, tenant) do
    feature_state
    |> FeatureState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a FeatureState.

  ## Examples

      iex> delete_feature_state(feature_state)
      {:ok, %FeatureState{}}

      iex> delete_feature_state(feature_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature_state(%FeatureState{} = feature_state, tenant) do
    Repo.delete(feature_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature_state changes.

  ## Examples

      iex> change_feature_state(feature_state)
      %Ecto.Changeset{source: %FeatureState{}}

  """
  def change_feature_state(%FeatureState{} = feature_state) do
    FeatureState.changeset(feature_state, %{})
  end

  alias Mudverse.Rooms.Condition

  @doc """
  Returns the list of conditions.

  ## Examples

      iex> list_conditions()
      [%Condition{}, ...]

  """
  def list_conditions(tenant) do
    Repo.all(Condition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single condition.

  Raises `Ecto.NoResultsError` if the Condition does not exist.

  ## Examples

      iex> get_condition!(123)
      %Condition{}

      iex> get_condition!(456)
      ** (Ecto.NoResultsError)

  """
  def get_condition!(id, tenant),
    do: Repo.get!(Condition, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a condition.

  ## Examples

      iex> create_condition(%{field: value})
      {:ok, %Condition{}}

      iex> create_condition(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_condition(attrs, tenant) do
    %Condition{}
    |> Condition.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a condition.

  ## Examples

      iex> update_condition(condition, %{field: new_value})
      {:ok, %Condition{}}

      iex> update_condition(condition, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_condition(%Condition{} = condition, attrs, tenant) do
    condition
    |> Condition.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a Condition.

  ## Examples

      iex> delete_condition(condition)
      {:ok, %Condition{}}

      iex> delete_condition(condition)
      {:error, %Ecto.Changeset{}}

  """
  def delete_condition(%Condition{} = condition, tenant) do
    Repo.delete(condition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking condition changes.

  ## Examples

      iex> change_condition(condition)
      %Ecto.Changeset{source: %Condition{}}

  """
  def change_condition(%Condition{} = condition) do
    Condition.changeset(condition, %{})
  end

  alias Mudverse.Rooms.DescriptionCondition

  @doc """
  Returns the list of descriptions_conditions.

  ## Examples

      iex> list_descriptions_conditions()
      [%DescriptionCondition{}, ...]

  """
  def list_descriptions_conditions(tenant) do
    Repo.all(DescriptionCondition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single description_condition.

  Raises `Ecto.NoResultsError` if the Description condition does not exist.

  ## Examples

      iex> get_description_condition!(123)
      %DescriptionCondition{}

      iex> get_description_condition!(456)
      ** (Ecto.NoResultsError)

  """
  def get_description_condition!(id, tenant),
    do: Repo.get!(DescriptionCondition, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a description_condition.

  ## Examples

      iex> create_description_condition(%{field: value})
      {:ok, %DescriptionCondition{}}

      iex> create_description_condition(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_description_condition(attrs, tenant) do
    %DescriptionCondition{}
    |> DescriptionCondition.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a description_condition.

  ## Examples

      iex> update_description_condition(description_condition, %{field: new_value})
      {:ok, %DescriptionCondition{}}

      iex> update_description_condition(description_condition, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_description_condition(%DescriptionCondition{} = description_condition, attrs, tenant) do
    description_condition
    |> DescriptionCondition.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a DescriptionCondition.

  ## Examples

      iex> delete_description_condition(description_condition)
      {:ok, %DescriptionCondition{}}

      iex> delete_description_condition(description_condition)
      {:error, %Ecto.Changeset{}}

  """
  def delete_description_condition(%DescriptionCondition{} = description_condition, tenant) do
    Repo.delete(description_condition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking description_condition changes.

  ## Examples

      iex> change_description_condition(description_condition)
      %Ecto.Changeset{source: %DescriptionCondition{}}

  """
  def change_description_condition(%DescriptionCondition{} = description_condition) do
    DescriptionCondition.changeset(description_condition, %{})
  end

  alias Mudverse.Rooms.NameCondition

  @doc """
  Returns the list of names_conditions.

  ## Examples

      iex> list_names_conditions()
      [%NameCondition{}, ...]

  """
  def list_names_conditions(tenant) do
    Repo.all(NameCondition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single name_condition.

  Raises `Ecto.NoResultsError` if the Name condition does not exist.

  ## Examples

      iex> get_name_condition!(123)
      %NameCondition{}

      iex> get_name_condition!(456)
      ** (Ecto.NoResultsError)

  """
  def get_name_condition!(id, tenant),
    do: Repo.get!(NameCondition, id,prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a name_condition.

  ## Examples

      iex> create_name_condition(%{field: value})
      {:ok, %NameCondition{}}

      iex> create_name_condition(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_name_condition(attrs, tenant) do
    %NameCondition{}
    |> NameCondition.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a name_condition.

  ## Examples

      iex> update_name_condition(name_condition, %{field: new_value})
      {:ok, %NameCondition{}}

      iex> update_name_condition(name_condition, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_name_condition(%NameCondition{} = name_condition, attrs, tenant) do
    name_condition
    |> NameCondition.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a NameCondition.

  ## Examples

      iex> delete_name_condition(name_condition)
      {:ok, %NameCondition{}}

      iex> delete_name_condition(name_condition)
      {:error, %Ecto.Changeset{}}

  """
  def delete_name_condition(%NameCondition{} = name_condition, tenant) do
    Repo.delete(name_condition, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking name_condition changes.

  ## Examples

      iex> change_name_condition(name_condition)
      %Ecto.Changeset{source: %NameCondition{}}

  """
  def change_name_condition(%NameCondition{} = name_condition) do
    NameCondition.changeset(name_condition, %{})
  end

  alias Mudverse.Rooms.ExitFeature

  @doc """
  Returns the list of exits_features.

  ## Examples

      iex> list_exits_features()
      [%ExitFeature{}, ...]

  """
  def list_exits_features(tenant) do
    Repo.all(ExitFeature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit_feature.

  Raises `Ecto.NoResultsError` if the Exit feature does not exist.

  ## Examples

      iex> get_exit_feature!(123)
      %ExitFeature{}

      iex> get_exit_feature!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit_feature!(id, tenant),
    do: Repo.get!(ExitFeature, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit_feature.

  ## Examples

      iex> create_exit_feature(%{field: value})
      {:ok, %ExitFeature{}}

      iex> create_exit_feature(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit_feature(attrs, tenant) do
    %ExitFeature{}
    |> ExitFeature.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit_feature.

  ## Examples

      iex> update_exit_feature(exit_feature, %{field: new_value})
      {:ok, %ExitFeature{}}

      iex> update_exit_feature(exit_feature, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit_feature(%ExitFeature{} = exit_feature, attrs, tenant) do
    exit_feature
    |> ExitFeature.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ExitFeature.

  ## Examples

      iex> delete_exit_feature(exit_feature)
      {:ok, %ExitFeature{}}

      iex> delete_exit_feature(exit_feature)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit_feature(%ExitFeature{} = exit_feature, tenant) do
    Repo.delete(exit_feature, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit_feature changes.

  ## Examples

      iex> change_exit_feature(exit_feature)
      %Ecto.Changeset{source: %ExitFeature{}}

  """
  def change_exit_feature(%ExitFeature{} = exit_feature) do
    ExitFeature.changeset(exit_feature, %{})
  end

  alias Mudverse.Rooms.StateAllowedState

  @doc """
  Returns the list of states_allowed_states.

  ## Examples

      iex> list_states_allowed_states()
      [%StateAllowedState{}, ...]

  """
  def list_states_allowed_states(tenant) do
    Repo.all(StateAllowedState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state_allowed_state.

  Raises `Ecto.NoResultsError` if the State allowed state does not exist.

  ## Examples

      iex> get_state_allowed_state!(123)
      %StateAllowedState{}

      iex> get_state_allowed_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state_allowed_state!(id, tenant),
    do: Repo.get!(StateAllowedState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state_allowed_state.

  ## Examples

      iex> create_state_allowed_state(%{field: value})
      {:ok, %StateAllowedState{}}

      iex> create_state_allowed_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state_allowed_state(attrs, tenant) do
    %StateAllowedState{}
    |> StateAllowedState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state_allowed_state.

  ## Examples

      iex> update_state_allowed_state(state_allowed_state, %{field: new_value})
      {:ok, %StateAllowedState{}}

      iex> update_state_allowed_state(state_allowed_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state_allowed_state(%StateAllowedState{} = state_allowed_state, attrs, tenant) do
    state_allowed_state
    |> StateAllowedState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a StateAllowedState.

  ## Examples

      iex> delete_state_allowed_state(state_allowed_state)
      {:ok, %StateAllowedState{}}

      iex> delete_state_allowed_state(state_allowed_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state_allowed_state(%StateAllowedState{} = state_allowed_state, tenant) do
    Repo.delete(state_allowed_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state_allowed_state changes.

  ## Examples

      iex> change_state_allowed_state(state_allowed_state)
      %Ecto.Changeset{source: %StateAllowedState{}}

  """
  def change_state_allowed_state(%StateAllowedState{} = state_allowed_state) do
    StateAllowedState.changeset(state_allowed_state, %{})
  end

  alias Mudverse.Rooms.StatePrerequisiteState

  @doc """
  Returns the list of states_prerequisite_states.

  ## Examples

      iex> list_states_prerequisite_states()
      [%StatePrerequisiteState{}, ...]

  """
  def list_states_prerequisite_states(tenant) do
    Repo.all(StatePrerequisiteState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state_prerequisite_state.

  Raises `Ecto.NoResultsError` if the State prerequisite state does not exist.

  ## Examples

      iex> get_state_prerequisite_state!(123)
      %StatePrerequisiteState{}

      iex> get_state_prerequisite_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state_prerequisite_state!(id, tenant),
    do: Repo.get!(StatePrerequisiteState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state_prerequisite_state.

  ## Examples

      iex> create_state_prerequisite_state(%{field: value})
      {:ok, %StatePrerequisiteState{}}

      iex> create_state_prerequisite_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state_prerequisite_state(attrs, tenant) do
    %StatePrerequisiteState{}
    |> StatePrerequisiteState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state_prerequisite_state.

  ## Examples

      iex> update_state_prerequisite_state(state_prerequisite_state, %{field: new_value})
      {:ok, %StatePrerequisiteState{}}

      iex> update_state_prerequisite_state(state_prerequisite_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state_prerequisite_state(%StatePrerequisiteState{} = state_prerequisite_state, attrs, tenant) do
    state_prerequisite_state
    |> StatePrerequisiteState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a StatePrerequisiteState.

  ## Examples

      iex> delete_state_prerequisite_state(state_prerequisite_state)
      {:ok, %StatePrerequisiteState{}}

      iex> delete_state_prerequisite_state(state_prerequisite_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state_prerequisite_state(%StatePrerequisiteState{} = state_prerequisite_state, tenant) do
    Repo.delete(state_prerequisite_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state_prerequisite_state changes.

  ## Examples

      iex> change_state_prerequisite_state(state_prerequisite_state)
      %Ecto.Changeset{source: %StatePrerequisiteState{}}

  """
  def change_state_prerequisite_state(%StatePrerequisiteState{} = state_prerequisite_state) do
    StatePrerequisiteState.changeset(state_prerequisite_state, %{})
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

  alias Mudverse.Rooms.ExitState

  @doc """
  Returns the list of exits_states.

  ## Examples

      iex> list_exits_states()
      [%ExitState{}, ...]

  """
  def list_exits_states(tenant) do
    Repo.all(ExitState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit_state.

  Raises `Ecto.NoResultsError` if the Exit state does not exist.

  ## Examples

      iex> get_exit_state!(123)
      %ExitState{}

      iex> get_exit_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit_state!(id, tenant),
    do: Repo.get!(ExitState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit_state.

  ## Examples

      iex> create_exit_state(%{field: value})
      {:ok, %ExitState{}}

      iex> create_exit_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit_state(attrs, tenant) do
    %ExitState{}
    |> ExitState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit_state.

  ## Examples

      iex> update_exit_state(exit_state, %{field: new_value})
      {:ok, %ExitState{}}

      iex> update_exit_state(exit_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit_state(%ExitState{} = exit_state, attrs, tenant) do
    exit_state
    |> ExitState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ExitState.

  ## Examples

      iex> delete_exit_state(exit_state)
      {:ok, %ExitState{}}

      iex> delete_exit_state(exit_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit_state(%ExitState{} = exit_state, tenant) do
    Repo.delete(exit_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit_state changes.

  ## Examples

      iex> change_exit_state(exit_state)
      %Ecto.Changeset{source: %ExitState{}}

  """
  def change_exit_state(%ExitState{} = exit_state) do
    ExitState.changeset(exit_state, %{})
  end

  alias Mudverse.Rooms.RoomActiveState

  @doc """
  Returns the list of rooms_active_states.

  ## Examples

      iex> list_rooms_active_states()
      [%RoomActiveState{}, ...]

  """
  def list_rooms_active_states(tenant) do
    Repo.all(RoomActiveState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single room_active_state.

  Raises `Ecto.NoResultsError` if the Room active state does not exist.

  ## Examples

      iex> get_room_active_state!(123)
      %RoomActiveState{}

      iex> get_room_active_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_room_active_state!(id, tenant),
    do: Repo.get!(RoomActiveState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a room_active_state.

  ## Examples

      iex> create_room_active_state(%{field: value})
      {:ok, %RoomActiveState{}}

      iex> create_room_active_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_room_active_state(attrs, tenant) do
    %RoomActiveState{}
    |> RoomActiveState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a room_active_state.

  ## Examples

      iex> update_room_active_state(room_active_state, %{field: new_value})
      {:ok, %RoomActiveState{}}

      iex> update_room_active_state(room_active_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_room_active_state(%RoomActiveState{} = room_active_state, attrs, tenant) do
    room_active_state
    |> RoomActiveState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a RoomActiveState.

  ## Examples

      iex> delete_room_active_state(room_active_state)
      {:ok, %RoomActiveState{}}

      iex> delete_room_active_state(room_active_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_room_active_state(%RoomActiveState{} = room_active_state, tenant) do
    Repo.delete(room_active_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking room_active_state changes.

  ## Examples

      iex> change_room_active_state(room_active_state)
      %Ecto.Changeset{source: %RoomActiveState{}}

  """
  def change_room_active_state(%RoomActiveState{} = room_active_state) do
    RoomActiveState.changeset(room_active_state, %{})
  end

  alias Mudverse.Rooms.FeatureActiveState

  @doc """
  Returns the list of features_active_states.

  ## Examples

      iex> list_features_active_states()
      [%FeatureActiveState{}, ...]

  """
  def list_features_active_states(tenant) do
    Repo.all(FeatureActiveState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single feature_active_state.

  Raises `Ecto.NoResultsError` if the Feature active state does not exist.

  ## Examples

      iex> get_feature_active_state!(123)
      %FeatureActiveState{}

      iex> get_feature_active_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_feature_active_state!(id, tenant),
    do: Repo.get!(FeatureActiveState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a feature_active_state.

  ## Examples

      iex> create_feature_active_state(%{field: value})
      {:ok, %FeatureActiveState{}}

      iex> create_feature_active_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_feature_active_state(attrs, tenant) do
    %FeatureActiveState{}
    |> FeatureActiveState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a feature_active_state.

  ## Examples

      iex> update_feature_active_state(feature_active_state, %{field: new_value})
      {:ok, %FeatureActiveState{}}

      iex> update_feature_active_state(feature_active_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_feature_active_state(%FeatureActiveState{} = feature_active_state, attrs, tenant) do
    feature_active_state
    |> FeatureActiveState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a FeatureActiveState.

  ## Examples

      iex> delete_feature_active_state(feature_active_state)
      {:ok, %FeatureActiveState{}}

      iex> delete_feature_active_state(feature_active_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_feature_active_state(%FeatureActiveState{} = feature_active_state, tenant) do
    Repo.delete(feature_active_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking feature_active_state changes.

  ## Examples

      iex> change_feature_active_state(feature_active_state)
      %Ecto.Changeset{source: %FeatureActiveState{}}

  """
  def change_feature_active_state(%FeatureActiveState{} = feature_active_state) do
    FeatureActiveState.changeset(feature_active_state, %{})
  end

  alias Mudverse.Rooms.ExitActiveState

  @doc """
  Returns the list of exits_active_states.

  ## Examples

      iex> list_exits_active_states()
      [%ExitActiveState{}, ...]

  """
  def list_exits_active_states(tenant) do
    Repo.all(ExitActiveState, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single exit_active_state.

  Raises `Ecto.NoResultsError` if the Exit active state does not exist.

  ## Examples

      iex> get_exit_active_state!(123)
      %ExitActiveState{}

      iex> get_exit_active_state!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exit_active_state!(id, tenant),
    do: Repo.get!(ExitActiveState, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a exit_active_state.

  ## Examples

      iex> create_exit_active_state(%{field: value})
      {:ok, %ExitActiveState{}}

      iex> create_exit_active_state(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exit_active_state(attrs, tenant) do
    %ExitActiveState{}
    |> ExitActiveState.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a exit_active_state.

  ## Examples

      iex> update_exit_active_state(exit_active_state, %{field: new_value})
      {:ok, %ExitActiveState{}}

      iex> update_exit_active_state(exit_active_state, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exit_active_state(%ExitActiveState{} = exit_active_state, attrs, tenant) do
    exit_active_state
    |> ExitActiveState.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a ExitActiveState.

  ## Examples

      iex> delete_exit_active_state(exit_active_state)
      {:ok, %ExitActiveState{}}

      iex> delete_exit_active_state(exit_active_state)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exit_active_state(%ExitActiveState{} = exit_active_state, tenant) do
    Repo.delete(exit_active_state, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exit_active_state changes.

  ## Examples

      iex> change_exit_active_state(exit_active_state)
      %Ecto.Changeset{source: %ExitActiveState{}}

  """
  def change_exit_active_state(%ExitActiveState{} = exit_active_state) do
    ExitActiveState.changeset(exit_active_state, %{})
  end

  alias Mudverse.Rooms.StateType

  @doc """
  Returns the list of state_types.

  ## Examples

      iex> list_state_types()
      [%StateType{}, ...]

  """
  def list_state_types(tenant) do
    Repo.all(StateType, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Gets a single state_type.

  Raises `Ecto.NoResultsError` if the State type does not exist.

  ## Examples

      iex> get_state_type!(123)
      %StateType{}

      iex> get_state_type!(456)
      ** (Ecto.NoResultsError)

  """
  def get_state_type!(id, tenant),
    do: Repo.get!(StateType, id, prefix: Triplex.to_prefix(tenant))

  @doc """
  Creates a state_type.

  ## Examples

      iex> create_state_type(%{field: value})
      {:ok, %StateType{}}

      iex> create_state_type(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_state_type(attrs, tenant) do
    %StateType{}
    |> StateType.changeset(attrs)
    |> Repo.insert(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Updates a state_type.

  ## Examples

      iex> update_state_type(state_type, %{field: new_value})
      {:ok, %StateType{}}

      iex> update_state_type(state_type, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_state_type(%StateType{} = state_type, attrs, tenant) do
    state_type
    |> StateType.changeset(attrs)
    |> Repo.update(prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Deletes a StateType.

  ## Examples

      iex> delete_state_type(state_type)
      {:ok, %StateType{}}

      iex> delete_state_type(state_type)
      {:error, %Ecto.Changeset{}}

  """
  def delete_state_type(%StateType{} = state_type, tenant) do
    Repo.delete(state_type, prefix: Triplex.to_prefix(tenant))
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking state_type changes.

  ## Examples

      iex> change_state_type(state_type)
      %Ecto.Changeset{source: %StateType{}}

  """
  def change_state_type(%StateType{} = state_type) do
    StateType.changeset(state_type, %{})
  end

  alias Mudverse.Rooms.Describable

  @doc """
  Returns the list of describables.

  ## Examples

      iex> list_describables()
      [%Describable{}, ...]

  """
  def list_describables do
    Repo.all(Describable)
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
  def get_describable!(id), do: Repo.get!(Describable, id)

  @doc """
  Creates a describable.

  ## Examples

      iex> create_describable(%{field: value})
      {:ok, %Describable{}}

      iex> create_describable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_describable(attrs \\ %{}) do
    %Describable{}
    |> Describable.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a describable.

  ## Examples

      iex> update_describable(describable, %{field: new_value})
      {:ok, %Describable{}}

      iex> update_describable(describable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_describable(%Describable{} = describable, attrs) do
    describable
    |> Describable.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a Describable.

  ## Examples

      iex> delete_describable(describable)
      {:ok, %Describable{}}

      iex> delete_describable(describable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_describable(%Describable{} = describable) do
    Repo.delete(describable)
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
  def list_nameables do
    Repo.all(Nameable)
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
  def get_nameable!(id), do: Repo.get!(Nameable, id)

  @doc """
  Creates a nameable.

  ## Examples

      iex> create_nameable(%{field: value})
      {:ok, %Nameable{}}

      iex> create_nameable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_nameable(attrs \\ %{}) do
    %Nameable{}
    |> Nameable.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a nameable.

  ## Examples

      iex> update_nameable(nameable, %{field: new_value})
      {:ok, %Nameable{}}

      iex> update_nameable(nameable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_nameable(%Nameable{} = nameable, attrs) do
    nameable
    |> Nameable.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a Nameable.

  ## Examples

      iex> delete_nameable(nameable)
      {:ok, %Nameable{}}

      iex> delete_nameable(nameable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_nameable(%Nameable{} = nameable) do
    Repo.delete(nameable)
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
  def list_featurables do
    Repo.all(Featurable)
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
  def get_featurable!(id), do: Repo.get!(Featurable, id)

  @doc """
  Creates a featurable.

  ## Examples

      iex> create_featurable(%{field: value})
      {:ok, %Featurable{}}

      iex> create_featurable(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_featurable(attrs \\ %{}) do
    %Featurable{}
    |> Featurable.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a featurable.

  ## Examples

      iex> update_featurable(featurable, %{field: new_value})
      {:ok, %Featurable{}}

      iex> update_featurable(featurable, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_featurable(%Featurable{} = featurable, attrs) do
    featurable
    |> Featurable.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a Featurable.

  ## Examples

      iex> delete_featurable(featurable)
      {:ok, %Featurable{}}

      iex> delete_featurable(featurable)
      {:error, %Ecto.Changeset{}}

  """
  def delete_featurable(%Featurable{} = featurable) do
    Repo.delete(featurable)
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
end
