# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Mudverse.Repo.insert!(%Mudverse.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.


alias Mudverse.Repo
alias Mudverse.Rooms
alias Mudverse.Rooms.{Room, Description, Name, Feature, Exit}

tenant = "tp"

{:ok, room} = Rooms.create_room(%{
  reference: "cave entrance tunnel"
}, tenant);

{:ok, title} = Rooms.create_content(%{
  body: %{
    "version": "0.3.1",
    "atoms": [],
    "cards": [],
    "markups": [],
    "sections": [
      [
        1,
        "h1",
        [
          [
            0,
            [],
            0,
            "A long, dark tunnel"
          ]
        ]
      ]
    ]
  }
}, tenant)

Rooms.create_room_title(%{
  room: room,
  title: title
}, tenant)

{:ok, description} = Rooms.create_content(%{
  body: %{
    "version": "0.3.1",
    "atoms": [],
    "cards": [],
    "markups": [],
    "sections": [
      [
        1,
        "p",
        [
          [
            0,
            [],
            0,
            "Moist, rugged, stone walls form a narrow tunnel winding down into the dark."
          ]
        ]
      ]
    ]
  }
}, tenant)

Rooms.create_room_description(%{
  room: room,
  description: description
}, tenant)

{:ok, exit_1} = Rooms.create_exit(%{
  room: room,
  reference: "cave",
  index: 0,
}, tenant)

{:ok, name} = Rooms.create_name(%{
  text: "cave"
}, tenant)

{:ok, description} = Rooms.create_content(%{
  body: %{
    "version": "0.3.1",
    "atoms": [],
    "cards": [],
    "markups": [],
    "sections": [
      [
        1,
        "p",
        [
          [
            0,
            [],
            0,
            "Darkness completely engulfs the passageway, you cannot see what lies beyond."
          ]
        ]
      ]
    ]
  }
}, tenant)

Rooms.create_exit_name(%{
  exit: exit_1,
  name: name
}, tenant)

Rooms.create_exit_description(%{
  exit: exit_1,
  description: description
}, tenant)
