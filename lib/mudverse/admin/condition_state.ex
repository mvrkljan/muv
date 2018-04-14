defmodule Mudverse.Admin.ConditionState do
  use Ecto.Schema
  import Ecto.Changeset


  schema "condition_states" do

    timestamps()
  end

  @doc false
  def changeset(condition_state, attrs) do
    condition_state
    |> cast(attrs, [])
    |> validate_required([])
  end
end
