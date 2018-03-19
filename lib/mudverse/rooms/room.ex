defmodule Mudverse.Rooms.Room do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Exit, RoomActiveState, RoomDescription, RoomFeature, RoomTitle, RoomState}

  schema "rooms" do
    field :reference, :string

    has_many :exits, Exit
    has_many :rooms_descriptions, RoomDescription
    has_many :descriptions, through: [:rooms_descriptions, :description]
    has_many :rooms_features, RoomFeature
    has_many :features, through: [:rooms_features, :feature]
    has_many :rooms_titles, RoomTitle
    has_many :titles, through: [:rooms_titles, :title]
    has_many :rooms_states, RoomState
    has_many :states, through: [:rooms_states, :state]
    has_many :rooms_active_states, RoomActiveState
    has_many :active_states, through: [:rooms_active_states, :state]

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:reference])
    |> validate_required([:reference])
  end
end
