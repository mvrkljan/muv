defmodule Mudverse.Rooms.Feature do
  use Ecto.Schema
  import Ecto.Changeset


  schema "feature" do
    field :default_description, :string
    field :default_name, :string
    field :room_id, :id

    timestamps()
  end

  @doc false
  def changeset(feature, attrs) do
    feature
    |> cast(attrs, [:default_name, :default_description])
    |> validate_required([:default_name, :default_description])
  end
end
