defmodule Mudverse.Rooms.Room do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Describable, Exit, Featurable, Nameable, Region, Stateable}

  schema "rooms" do
    field :reference, :string

    has_many :exits, Exit
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :featurable, Featurable
    has_many :features, through: [:featurable, :features]
    belongs_to :nameable, Nameable
    has_many :names, through: [:nameable, :names]
    belongs_to :region, Region, on_replace: :update
    belongs_to :stateable, Stateable
    has_many :states, through: [:stateable, :states]

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
    #|> put_assoc(:region, attrs[:region])
  end

  def insert_changeset(room, attrs) do
    changeset(room, attrs)
    |> put_assoc(:describable, attrs[:describable], required: true)
    |> put_assoc(:featurable, attrs[:featurable], required: true)
    |> put_assoc(:nameable, attrs[:nameable], required: true)
    |> put_assoc(:region, attrs[:region])
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
