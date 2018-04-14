defmodule Mudverse.Rooms.Exit do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, Describable, Exit, Featurable, Nameable, Room, Stateable}

  schema "exits" do
    field :reference, :string
    field :index, :integer

    belongs_to :room, Room
    belongs_to :exit, Exit
    belongs_to :conditionable, Conditionable
    has_many :condition_sets, through: [:conditionable, :condition_sets]
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :featurable, Featurable
    has_many :features, through: [:featurable, :features]
    belongs_to :nameable, Nameable
    has_many :names, through: [:nameable, :names]
    belongs_to :stateable, Stateable
    has_many :states, through: [:stateable, :states]

    timestamps()
  end

  @doc false
  def changeset(exit, attrs) do
    exit
    |> cast(attrs, [:index, :reference])
    |> validate_required([:index, :reference])
    |> cast(attrs, [])
    |> put_assoc(:describable, attrs[:describable], required: true)
    |> put_assoc(:exit, attrs[:exit])
    |> put_assoc(:featurable, attrs[:featurable], required: true)
    |> put_assoc(:nameable, attrs[:nameable], required: true)
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
