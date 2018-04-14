defmodule Mudverse.Rooms.Feature do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Describable, Featurable, Nameable, Stateable}

  schema "features" do
    field :reference, :string

    belongs_to :featurable, Featurable
    has_many :features, through: [:featurable, :features]
    belongs_to :parent_featurable, Featurable, foreign_key: :parent_featurable_id
    belongs_to :conditionable, Conditionable
    has_many :condition_sets, through: [:conditionable, :condition_sets]
    belongs_to :describable, Describable
    has_many :descriptions, through: [:describable, :descriptions]
    belongs_to :nameable, Nameable
    has_many :names, through: [:nameable, :names]
    belongs_to :stateable, Stateable
    has_many :states, through: [:stateable, :states]

    timestamps()
  end

  @doc false
  def changeset(feature, attrs) do
    feature
    |> cast(attrs, [:reference])
    |> validate_required([])
    |> put_assoc(:describable, attrs[:describable], required: true)
    |> put_assoc(:featurable, attrs[:featurable], required: true)
    |> put_assoc(:nameable, attrs[:nameable], required: true)
    |> put_assoc(:parent_featurable, attrs[:parent_featurable], required: true)
    |> put_assoc(:stateable, attrs[:stateable], required: true)
  end
end
