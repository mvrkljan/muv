defmodule Mudverse.Rooms.CommandStateTrigger do
  use Ecto.Schema
  import Ecto.Changeset


  schema "command_state_triggers" do
    field :command, :string
    field :options, :map
    field :state_trigger_id, :id

    timestamps()
  end

  @doc false
  def changeset(command_state_trigger, attrs) do
    command_state_trigger
    |> cast(attrs, [:command, :options])
    |> validate_required([:command, :options])
  end
end
