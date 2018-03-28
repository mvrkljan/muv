defmodule MudverseWeb.Admin.API.RoomView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "rooms"

  def fields do
    [:reference]
  end
end
