defmodule MudverseWeb.Admin.API.NameableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "nameable"

  alias MudverseWeb.Admin.API.{NameView}

  def fields(), do: []

  def relationships(), do: [names: NameView]
end
