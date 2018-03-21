defmodule Mudverse.Rooms.ExitDescription do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Description, Exit}

  @primary_key false
  schema "exits_descriptions" do
    belongs_to :exit, Exit
    belongs_to :description, Description

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(exit_description, attrs) do
    exit_description
    |> cast(attrs, [])
    |> put_assoc(:exit, attrs[:exit], required: true)
    |> put_assoc(:description, attrs[:description], required: true)
  end
end
