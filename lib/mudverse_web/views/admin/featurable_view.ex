defmodule MudverseWeb.Admin.API.FeaturableView do
  use MudverseWeb, :view
  alias MudverseWeb.FeaturableView

  def render("index.json", %{featurables: featurables}) do
    %{data: render_many(featurables, FeaturableView, "featurable.json")}
  end

  def render("show.json", %{featurable: featurable}) do
    %{data: render_one(featurable, FeaturableView, "featurable.json")}
  end

  def render("featurable.json", %{featurable: featurable}) do
    %{id: featurable.id}
  end
end
