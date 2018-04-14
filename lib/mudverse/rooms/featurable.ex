defmodule Mudverse.Rooms.Featurable do
  use Ecto.Schema
  import Ecto.Changeset
  import Mudverse.Support.ChangesetValidations

  alias Mudverse.Rooms.{Exit, Feature, Room}

  @valid_types [:exit, :feature, :room]

  schema "featurables" do
    field :type, Mudverse.Support.AtomType

    has_one :exit, Exit
    has_one :feature, Feature
    has_one :room, Room

    has_many :features, Feature, foreign_key: :parent_featurable_id

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(featurable, attrs) do
    featurable
    |> cast(attrs, [:type])
    |> validate_required([:type])
    |> validate_type(@valid_types)
  end
end
