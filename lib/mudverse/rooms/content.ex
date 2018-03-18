defmodule Mudverse.Rooms.Content do
  use Ecto.Schema
  import Ecto.Changeset

  schema "contents" do
    field :body, :map

    timestamps()
  end

  @doc false
  def changeset(description, attrs) do
    description
    |> cast(attrs, [:body])
    |> validate_required([:body])
  end
end
