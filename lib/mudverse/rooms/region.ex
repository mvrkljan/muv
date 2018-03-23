defmodule Mudverse.Rooms.Region do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Describable, Nameable, Region, Room, Stateable}

  schema "regions" do
    field :reference, :string

    belongs_to :region, Region
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :nameable, Nameable
    has_many :names, through: [:nameable, :names]
    has_many :regions, Region
    has_many :rooms, Room
    belongs_to :stateable, Stateable
    has_many :states, through: [:stateable, :states]

    timestamps()
  end

  @doc false
  def changeset(region, attrs) do
    region
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
    |> put_assoc(:describable, attrs[:describable], required: true)
    |> put_assoc(:nameable, attrs[:nameable], required: true)
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
