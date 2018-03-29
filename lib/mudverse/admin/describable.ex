defmodule Mudverse.Admin.Describable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Admin.Description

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
