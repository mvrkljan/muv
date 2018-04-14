defmodule MudverseWeb.Admin.API.StateableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "stateables"

  alias MudverseWeb.Admin.API.{StateView}

  def fields(), do: []

  def relationships(), do: [
    states: StateView,
    exit: {ExitView, :include},
    feature: {FeatureView, :include},
    region: {RegionView, :include},
    room: {RoomView, :include}
  ]
end
