defmodule MudverseWeb.Admin.API.ConditionStateView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "condition-states"

  alias MudverseWeb.Admin.API.{ConditionSetView, StateView}

  def fields(), do: [
    :active?
  ]

  def relationships(), do: [
    condition_sets: ConditionSetView,
    state: StateView
  ]
end
