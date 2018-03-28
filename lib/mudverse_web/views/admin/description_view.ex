defmodule MudverseWeb.Admin.API.DescriptionView do
  use MudverseWeb, :view
  alias MudverseWeb.DescriptionView

  def render("index.json", %{descriptions: descriptions}) do
    %{data: render_many(descriptions, DescriptionView, "description.json")}
  end

  def render("show.json", %{description: description}) do
    %{data: render_one(description, DescriptionView, "description.json")}
  end

  def render("description.json", %{description: description}) do
    %{id: description.id,
      body: description.body}
  end
end
