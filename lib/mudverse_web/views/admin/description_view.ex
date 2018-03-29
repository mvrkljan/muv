defmodule MudverseWeb.Admin.API.DescriptionView do
  use MudverseWeb, :view
  use JSONAPI.View, type: "descriptions"

  alias MudverseWeb.Admin.API.{DescribableView}

  def fields(), do: [:body]

  def relationships(), do: [describable: DescribableView]
end
