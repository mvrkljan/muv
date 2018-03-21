defmodule Mudverse.Rooms.FeatureDescription do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Description, Feature}

  @primary_key false
  schema "features_descriptions" do
    belongs_to :feature, Feature
    belongs_to :description, Description

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(feature_description, attrs) do
    feature_description
    |> cast(attrs, [])
    |> put_assoc(:feature, attrs[:feature], required: true)
    |> put_assoc(:description, attrs[:description], required: true)
  end
end
