defmodule Mudverse.Rooms.Name do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Conditionable, Nameable}

  schema "names" do
    field :index, :integer
    field :text, :string

    belongs_to :conditionable, Conditionable
    belongs_to :nameable, Nameable

    timestamps()
  end

  @doc false
  def changeset(name, attrs) do
    name
    |> cast(attrs, [:index, :text])
    |> validate_required([:index, :text])
  end

  def insert_changeset(name, attrs) do
    changeset(name, attrs)
    |> put_assoc(:conditionable, attrs[:conditionable], required: true)
    |> put_assoc(:nameable, attrs[:nameable], required: true)
  end
end
