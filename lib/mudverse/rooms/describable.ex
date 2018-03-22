defmodule Mudverse.Rooms.Describable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.Description

  schema "describables" do
    has_many :descriptions, Description

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(describable, attrs) do
    describable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
