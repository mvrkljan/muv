defmodule Mudverse.Admin do
  @moduledoc """
  The Admin context.
  """

  import Ecto.Query, warn: false
  alias Mudverse.Repo

  alias Mudverse.Admin.Room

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
  def get_room!(id, tenant),
    do: Repo.get!(Room, id, prefix: Triplex.to_prefix(tenant))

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

  alias Mudverse.Admin.Description

  @doc """
  Returns the list of descriptions.

  ## Examples

      iex> list_descriptions()
      [%Description{}, ...]

  """
  def list_descriptions do
    Repo.all(Description)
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
  def get_description!(id), do: Repo.get!(Description, id)

  @doc """
  Creates a description.

  ## Examples

      iex> create_description(%{field: value})
      {:ok, %Description{}}

      iex> create_description(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_description(attrs \\ %{}) do
    %Description{}
    |> Description.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a description.

  ## Examples

      iex> update_description(description, %{field: new_value})
      {:ok, %Description{}}

      iex> update_description(description, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_description(%Description{} = description, attrs) do
    description
    |> Description.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a Description.

  ## Examples

      iex> delete_description(description)
      {:ok, %Description{}}

      iex> delete_description(description)
      {:error, %Ecto.Changeset{}}

  """
  def delete_description(%Description{} = description) do
    Repo.delete(description)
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

  alias Mudverse.Admin.Describable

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

  alias Mudverse.Admin.Nameable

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

  alias Mudverse.Admin.Name

  @doc """
  Returns the list of names.

  ## Examples

      iex> list_names()
      [%Name{}, ...]

  """
  def list_names do
    Repo.all(Name)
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
  def get_name!(id), do: Repo.get!(Name, id)

  @doc """
  Creates a name.

  ## Examples

      iex> create_name(%{field: value})
      {:ok, %Name{}}

      iex> create_name(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_name(attrs \\ %{}) do
    %Name{}
    |> Name.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a name.

  ## Examples

      iex> update_name(name, %{field: new_value})
      {:ok, %Name{}}

      iex> update_name(name, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_name(%Name{} = name, attrs) do
    name
    |> Name.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a Name.

  ## Examples

      iex> delete_name(name)
      {:ok, %Name{}}

      iex> delete_name(name)
      {:error, %Ecto.Changeset{}}

  """
  def delete_name(%Name{} = name) do
    Repo.delete(name)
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
