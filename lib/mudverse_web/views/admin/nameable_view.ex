defmodule MudverseWeb.Admin.API.NameableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "nameables"

  alias MudverseWeb.Admin.API.{NameView}

  def fields(), do: []

  def relationships(), do: [names: NameView]
end
