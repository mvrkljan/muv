defmodule MudverseWeb.Admin.API.ExitView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "exits"

  alias MudverseWeb.Admin.API.{ConditionableView, DescribableView, NameableView, RoomView}

  def fields(), do: [:reference]

  def relationships(), do: [
    conditionable: ConditionableView,
    describable: DescribableView,
    nameable: NameableView,
    room: RoomView
  ]
end
