defmodule MudverseWeb.Admin.API.DescriptionView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "description"

  alias MudverseWeb.Admin.API.{DescribableView}

  def fields(), do: [:body]

  def relationships(), do: []
end
