defmodule Mudverse.Repo.Migrations.CreateRoomsTitles do
  use Ecto.Migration

  def change do
    create table(:rooms_titles) do
      add :room_id, references(:rooms, on_delete: :delete_all)
      add :title_id, references(:contents, on_delete: :delete_all)

      timestamps(updated_at: false)
    end

    create index(:rooms_titles, [:room_id])
    create index(:rooms_titles, [:title_id], unique: true)
  end
end
