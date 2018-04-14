defmodule MudverseWeb.Admin.API.StateView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "states"

  alias MudverseWeb.Admin.API.{StateableView}

  def fields(), do: [
    :active?,
    :duration,
    :reference,
    :state_type,
    :inserted_at,
    :updated_at
  ]

  def relationships(), do: [
    stateable: StateableView
  ]
end
