defmodule MudverseWeb.Admin.API.DescribableView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "describables"

  alias MudverseWeb.Admin.API.{DescriptionView}

  def fields(), do: []

  def relationships(), do: [descriptions: DescriptionView]
end
