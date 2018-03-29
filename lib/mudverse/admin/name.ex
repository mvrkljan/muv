defmodule Mudverse.Admin.Name do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Admin.Nameable

  schema "names" do
    field :text, :string

    belongs_to :nameable, Nameable

    timestamps()
  end

  @doc false
  def changeset(name, attrs) do
    name
    |> cast(attrs, [])
    |> validate_required([])
  end
end
