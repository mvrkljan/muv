defmodule Mudverse.Rooms.FeatureName do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Feature, Name}

  @primary_key false
  schema "features_names" do
    belongs_to :feature, Feature
    belongs_to :name, Name

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(feature_name, attrs) do
    feature_name
    |> cast(attrs, [])
    |> put_assoc(:feature, attrs[:feature], required: true)
    |> put_assoc(:name, attrs[:name], required: true)
  end
end
