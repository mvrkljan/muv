defmodule Mudverse.Admin.ConditionSet do
  use Ecto.Schema
  import Ecto.Changeset


  schema "condition_sets" do

    timestamps()
  end

  @doc false
  def changeset(condition_set, attrs) do
    condition_set
    |> cast(attrs, [])
    |> validate_required([])
  end
end
