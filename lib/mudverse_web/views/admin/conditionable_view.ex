defmodule MudverseWeb.Admin.API.ConditionableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "conditionables"

  alias MudverseWeb.Admin.API.{ConditionSetView, DescriptionView, ExitView, FeatureView, NameView, StateView}

  def fields(), do: [
    :operator
  ]

  def relationships(), do: [
    condition_sets: ConditionSetView,
    description: {DescriptionView, :include},
    exit: {ExitView, :include},
    feature: {FeatureView, :include},
    name: {NameView, :include},
    state: {StateView, :include}
  ]
end
