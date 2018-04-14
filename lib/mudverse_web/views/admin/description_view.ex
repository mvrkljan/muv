defmodule MudverseWeb.Admin.API.DescriptionView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "descriptions"

  alias MudverseWeb.Admin.API.{ConditionableView, DescribableView}

  def fields(), do: [:body]

  def relationships(), do: [
    conditionable: ConditionableView,
    describable: DescribableView
  ]
end
