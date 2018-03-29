defmodule Mudverse.Admin.Nameable do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Admin.Name

  schema "nameables" do
    has_many :names, Name

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(nameable, attrs) do
    nameable
    |> cast(attrs, [])
    |> validate_required([])
  end
end
