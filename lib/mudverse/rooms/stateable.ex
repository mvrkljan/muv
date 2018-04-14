defmodule Mudverse.Rooms.Stateable do
  use Ecto.Schema
  import Ecto.Changeset
  import Mudverse.Support.ChangesetValidations

  alias Mudverse.Rooms.{Exit, Feature, Region, Room, State}

  @valid_types [:exit, :feature, :region, :room]

  schema "stateables" do
    field :type, Mudverse.Support.AtomType

    has_one :exit, Exit
    has_one :feature, Feature
    has_one :region, Region
    has_one :room, Room

    has_many :states, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(stateable, attrs) do
    stateable
    |> cast(attrs, [:type])
    |> validate_required([:type])
    |> validate_type(@valid_types)
  end
end
