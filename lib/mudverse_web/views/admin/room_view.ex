defmodule MudverseWeb.Admin.API.RoomView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "rooms"

  alias MudverseWeb.Admin.API.{DescribableView, NameableView}

  def fields(), do: [:reference]

  def relationships(), do:
    [describable: DescribableView, nameable: NameableView]
end
