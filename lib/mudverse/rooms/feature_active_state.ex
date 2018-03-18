defmodule Mudverse.Rooms.FeatureActiveState do
  use Ecto.Schema
  import Ecto.Changeset


  schema "features_active_states" do
    field :feature_id, :id
    field :state_id, :id

    timestamps()
  end

  @doc false
  def changeset(feature_active_state, attrs) do
    feature_active_state
    |> cast(attrs, [])
    |> validate_required([])
  end
end
