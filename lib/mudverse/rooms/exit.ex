defmodule Mudverse.Rooms.Exit do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Exit, ExitDescription, ExitFeature, ExitName, Room}

  schema "exits" do
    field :reference, :string
    field :index, :integer
    belongs_to :room, Room
    belongs_to :exit, Exit
    has_many :exits_descriptions, ExitDescription
    has_many :descriptions, through: [:exits_descriptions, :description]
    has_many :exits_features, ExitFeature
    has_many :features, through: [:exits_features, :feature]
    has_many :exits_names, ExitName
    has_many :names, through: [:exits_names, :name]

    timestamps()
  end

  @doc false
  def changeset(exit, attrs) do
    exit
    |> cast(attrs, [:reference, :index])
    |> validate_required([:index])
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:exit, attrs[:exit])
  end
end
