defmodule Mudverse.Rooms.Feature do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{FeatureDescription, FeatureFeature, FeatureName}

  schema "features" do
    field :reference, :string

    has_many :features_features, FeatureFeature
    has_many :features, through: [:features_features, :feature]
    has_many :features_descriptions, FeatureDescription
    has_many :descriptions, through: [:features_descriptions, :description]
    has_many :features_names, FeatureName
    has_many :names, through: [:features_names, :name]

    timestamps()
  end

  @doc false
  def changeset(feature, attrs) do
    feature
    |> cast(attrs, [:reference])
    |> validate_required([])
  end
end
