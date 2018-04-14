defmodule MudverseWeb.Admin.API.NameView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "names"

  alias MudverseWeb.Admin.API.{ConditionableView, NameableView}

  def fields(), do: [:text]

  def relationships(), do: [
    conditionable: ConditionableView,
    nameable: NameableView
  ]
end
