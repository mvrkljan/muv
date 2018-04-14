defmodule Mudverse.Rooms.Describable do
  use Ecto.Schema
  import Ecto.Changeset
  import Mudverse.Support.ChangesetValidations

  alias Mudverse.Rooms.{Exit, Feature, Description, Region, Room}

  @valid_types [:exit, :feature, :region, :room, :state]

  schema "describables" do
    field :type, Mudverse.Support.AtomType

    has_one :exit, Exit
    has_one :feature, Feature
    has_one :region, Region
    has_one :room, Room

    has_many :descriptions, Description

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(describable, attrs) do
    describable
    |> cast(attrs, [:type])
    |> validate_required([:type])
    |> validate_type(@valid_types)
  end
end
