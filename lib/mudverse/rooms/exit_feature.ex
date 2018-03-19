defmodule Mudverse.Rooms.ExitFeature do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Exit, Feature}

  @primary_key false
  schema "exits_features" do
    belongs_to :exit, Exit
    belongs_to :feature, Feature

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(exit_feature, attrs) do
    exit_feature
    |> cast(attrs, [])
    |> put_assoc(:exit, attrs[:exit], required: true)
    |> put_assoc(:feature, attrs[:feature], required: true)
  end
end
