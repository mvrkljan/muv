defmodule Mudverse.Rooms.RoomFeature do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Feature, Room}

  @primary_key false
  schema "rooms_features" do
    belongs_to :feature, Feature
    belongs_to :room, Room

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(room_feature, attrs) do
    room_feature
    |> cast(attrs, [])
    |> put_assoc(:room, attrs[:room], required: true)
    |> put_assoc(:feature, attrs[:feature], required: true)
  end
end
