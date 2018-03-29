defmodule Mudverse.Admin.Room do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Admin.{Describable, Nameable}

  schema "rooms" do
    field :reference, :string
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :nameable, Nameable
    has_many :names, through: [:nameable, :names]

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
  end
end
