defmodule MudverseWeb.Admin.API.NameView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "name"

  alias MudverseWeb.Admin.API.{NameableView}

  def fields(), do: [:text]

  def relationships(), do: []
end
