defmodule Mudverse.Rooms.Conditionable do
  use Ecto.Schema
  import Ecto.Changeset
  import Mudverse.Support.ChangesetValidations

  alias Mudverse.Rooms.{ConditionSet, Description, Exit, Feature, Name, State}

  @valid_types [:description, :exit, :feature, :name, :state]

  schema "conditionables" do
    field :type, Mudverse.Support.AtomType
    field :operator, Mudverse.Support.AtomType, default: :and

    has_one :description, Description
    has_one :exit, Exit
    has_one :feature, Feature
    has_one :name, Name
    has_one :state, State

    has_many :condition_sets, ConditionSet

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(conditionable, attrs) do
    conditionable
    |> cast(attrs, [:type, :operator])
    |> validate_required([:type])
    |> validate_type(@valid_types)
  end
end
