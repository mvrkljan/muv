defmodule Mudverse.Rooms.FeatureState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Feature, State}

  @primary_key false
  schema "features_states" do
    belongs_to :feature, Feature
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(feature_state, attrs) do
    feature_state
    |> cast(attrs, [])
    |> put_assoc(:feature, attrs[:feature], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
