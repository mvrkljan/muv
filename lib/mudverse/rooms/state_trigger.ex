defmodule Mudverse.Rooms.StateTrigger do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.State

  schema "state_triggers" do
    field :index, :integer
    field :reference, :string
    belongs_to :state, State

    timestamps()
  end

  @doc false
  def changeset(state_trigger, attrs) do
    state_trigger
    |> cast(attrs, [:reference, :index])
    |> put_assoc(:state, attrs[:state], required: true)
  end
end
