defmodule Mudverse.Rooms.FeatureFeature do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.Feature

  @primary_key false
  schema "features_features" do
    belongs_to :parent, Feature
    belongs_to :feature, Feature

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(feature_feature, attrs) do
    feature_feature
    |> cast(attrs, [])
    |> put_assoc(:parent, attrs[:parent], required: true)
    |> put_assoc(:feature, attrs[:feature], required: true)
  end
end
