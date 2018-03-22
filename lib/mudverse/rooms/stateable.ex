defmodule Mudverse.Rooms.Stateable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.State

  schema "stateables" do
    has_many :states, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(stateable, attrs) do
    stateable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
