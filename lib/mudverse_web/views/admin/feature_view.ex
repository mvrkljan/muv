defmodule MudverseWeb.Admin.API.FeatureView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "features"

  alias MudverseWeb.Admin.API.{ConditionableView, DescribableView, NameableView, FeaturableView}

  def fields(), do: [:reference]

  def relationships(), do: [
    conditionable: ConditionableView,
    describable: DescribableView,
    nameable: NameableView,
    featurable: FeaturableView
  ]
end
