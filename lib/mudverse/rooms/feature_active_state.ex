defmodule Mudverse.Rooms.FeatureActiveState do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key false
  schema "features_active_states" do
    field :feature_id, :id
    field :state_id, :id

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(feature_active_state, attrs) do
    feature_active_state
    |> cast(attrs, [])
    |> validate_required([])
  end
end
