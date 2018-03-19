defmodule Mudverse.Rooms.ExitState do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Exit, State}

  @primary_key false
  schema "exits_states" do
    belongs_to :exit, Exit
    belongs_to :state, State

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(exit_state, attrs) do
    exit_state
    |> cast(attrs, [])
    |> put_assoc(:exit, attrs[:exit], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
