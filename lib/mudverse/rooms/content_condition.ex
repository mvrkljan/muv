defmodule Mudverse.Rooms.ContentCondition do
  use Ecto.Schema
  import Ecto.Changeset

  alias Mudverse.Rooms.{Content, Condition}

  @primary_key false
  schema "contents_conditions" do
    belongs_to :content, Content
    belongs_to :condition, Condition

    timestamps(updated_at: false)
  end

  @doc false
  def changeset(content_condition, attrs) do
    content_condition
    |> cast(attrs, [])
    |> put_assoc(:content, attrs[:content], required: true)
    |> put_assoc(:condition, attrs[:condition], required: true)
  end
end
