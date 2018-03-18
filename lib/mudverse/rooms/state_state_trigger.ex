defmodule Mudverse.Rooms.StateStateTrigger do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{StateTrigger, State}

  schema "state_state_triggers" do
    field :active, :boolean, default: false
    field :options, :map
    belongs_to :state_trigger, StateTrigger
    belongs_to :state, State

    timestamps()
  end

  @doc false
  def changeset(state_state_trigger, attrs) do
    state_state_trigger
    |> cast(attrs, [:active, :options])
    |> put_assoc(:state_trigger, attrs[:state_trigger], required: true)
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
