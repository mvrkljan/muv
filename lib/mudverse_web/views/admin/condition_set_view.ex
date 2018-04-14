defmodule MudverseWeb.Admin.API.ConditionSetView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "condition-sets"

  alias MudverseWeb.Admin.API.{ConditionableView, ConditionSetView, ConditionStateView}

  def fields(), do: [
    :operator
  ]

  def relationships(), do: [
    conditionable: ConditionableView,
    condition_set: ConditionSetView,
    condition_sets: ConditionSetView,
    condition_states: ConditionStateView
  ]
end
