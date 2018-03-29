defmodule Mudverse.Admin.Description do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Admin.Describable

  schema "descriptions" do
    field :body, :map

    belongs_to :describable, Describable

    timestamps()
  end

  @doc false
  def changeset(description, attrs) do
    description
    |> cast(attrs, [:body])
    |> validate_required([:body])
  end
end
