defmodule Mudverse.Rooms.ExitActiveState do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key false
  schema "exits_active_states" do
    field :exit_id, :id
    field :state_id, :id

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(exit_active_state, attrs) do
    exit_active_state
    |> cast(attrs, [])
    |> validate_required([])
  end
end
