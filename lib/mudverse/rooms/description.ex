defmodule Mudverse.Rooms.Description do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, Describable}

  schema "descriptions" do
    field :index, :integer
    field :body, :map

    belongs_to :conditionable, Conditionable
    has_many :condition_sets, through: [:conditionable, :condition_sets]
    belongs_to :describable, Describable

    timestamps()
  end

  @doc false
  def changeset(description, attrs) do
    description
    |> cast(attrs, [:index, :body])
    |> validate_required([:index, :body])
  end

  def insert_changeset(description, attrs) do
    changeset(description, attrs)
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
    |> put_assoc(:describable, attrs[:describable], required: true)
  end
end
