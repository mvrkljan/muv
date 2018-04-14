defmodule Mudverse.Rooms.Nameable do
  use Ecto.Schema
  import Ecto.Changeset
  import Mudverse.Support.ChangesetValidations

  alias Mudverse.Rooms.{Exit, Feature, Name, Region, Room}

  @valid_types [:exit, :feature, :region, :room]

  schema "nameables" do
    field :type, Mudverse.Support.AtomType

    has_one :exit, Exit
    has_one :feature, Feature
    has_one :region, Region
    has_one :room, Room

    has_many :names, Name

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(nameable, attrs) do
    nameable
    |> cast(attrs, [:type])
    |> validate_required([:type])
    |> validate_type(@valid_types)
  end
end
