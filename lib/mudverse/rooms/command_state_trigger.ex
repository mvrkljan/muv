defmodule Mudverse.Rooms.CommandStateTrigger do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.StateTrigger

  schema "command_state_triggers" do
    field :command, :string
    field :duration, :integer
    field :options, :map
    field :triggered?, :boolean

    belongs_to :state_trigger, StateTrigger

    timestamps()
  end

  @doc false
  def changeset(command_state_trigger, attrs) do
    command_state_trigger
    |> cast(attrs, [:command, :duration, :options, :triggered?])
    |> validate_required([:command])
  end
end
