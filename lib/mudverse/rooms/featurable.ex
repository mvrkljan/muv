defmodule Mudverse.Rooms.Featurable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.Feature

  schema "featurables" do
    has_many :features, Feature, foreign_key: :parent_featurable_id

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(featurable, attrs) do
    featurable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
