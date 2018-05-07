defmodule MudverseWeb.Admin.API.StateableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "stateables"

  alias MudverseWeb.Admin.API.{StateView, ExitView, RoomView, RegionView, FeatureView}

  def fields(), do: [
    :type
  ]

  def relationships(), do: [
    states: StateView,
    exit: {ExitView, :include},
    feature: {FeatureView, :include},
    region: {RegionView, :include},
    room: {RoomView, :include}
  ]
end
