defmodule Mudverse.Rooms.ExitName do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Exit, Name}

  @primary_key false
  schema "exits_names" do
    belongs_to :exit, Exit
    belongs_to :name, Name

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(exit_name, attrs) do
    exit_name
    |> cast(attrs, [])
    |> put_assoc(:exit, attrs[:exit], required: true)
    |> put_assoc(:name, attrs[:name], required: true)
  end
end
