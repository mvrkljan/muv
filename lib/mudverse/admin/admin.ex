defmodule Mudverse.Admin do
  @moduledoc """
  The Admin context.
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
  def list_rooms(tenant, preload \\ []) do
    Repo.all(Room, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
  def get_room!(id, tenant, preload \\ []) do
    Repo.get!(Room, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
      [%Description{}, ...]

  """
  def list_descriptions(tenant, preload \\ []) do
    Repo.all(Description, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
  def get_description!(id, tenant, preload \\ []) do
    Repo.get!(Description, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
  end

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

  alias Mudverse.Rooms.Describable

  @doc """
  Returns the list of describables.

  ## Examples

      iex> list_describables()
      [%Describable{}, ...]

  """
  def list_describables(tenant, preload \\ []) do
    Repo.all(Describable, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
  def get_describable!(id, tenant, preload \\ []) do
    Repo.get!(Describable, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
  end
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
  def list_nameables(tenant, preload \\ []) do
    Repo.all(Nameable, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
  def get_nameable!(id, tenant, preload \\ []) do
    Repo.get!(Nameable, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
  end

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
    |> Nameable.insert_changeset(attrs)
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

  alias Mudverse.Rooms.Name

  @doc """
  Returns the list of names.

  ## Examples

      iex> list_names()
      [%Name{}, ...]

  """
  def list_names(tenant, preload \\ []) do
    Repo.all(Name, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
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
  def get_name!(id, tenant, preload \\ []) do
    Repo.get!(Name, id, prefix: Triplex.to_prefix(tenant))
    |> Repo.preload(preload)
  end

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
end
