defmodule Mudverse.Rooms.Description do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, Describable}

  schema "descriptions" do
    field :body, :map

    belongs_to :conditionable, Conditionable
    has_many :condition_sets, through: [:conditionable, :condition_sets]
    belongs_to :describable, Describable

    timestamps()
  end

  @doc false
  def changeset(description, attrs) do
    description
    |> cast(attrs, [:body])
    |> validate_required([:body])
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
    |> put_assoc(:describable, attrs[:describable], required: true)
  end
end
