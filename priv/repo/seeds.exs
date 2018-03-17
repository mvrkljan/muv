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
  reference: "trap room"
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
            "An oval-shaped room with high walls"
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

{:ok, default_description} = Rooms.create_content(%{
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
            "Large, engraved symbols adorn the high walls of this room, stretching from floor to ceiling. In the middle of the room sits a pedesetal with what looks like a golden button on top of it."
          ]
        ]
      ]
    ]
  }
}, tenant)

{:ok, room_button_pressed_description} = Rooms.create_content(%{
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
            "A strange hum resonates throughout the room, originating from the pedestal. Waves of what seems to be hot air eminate from it in irregular intervals."
          ]
        ]
      ]
    ]
  }
}, tenant)

Rooms.create_room_description(%{
  room: room,
  description: default_description
}, tenant)

Rooms.create_room_description(%{
  room: room,
  description: room_button_pressed_description
}, tenant)

{:ok, exit_1} = Rooms.create_exit(%{
  room: room,
  reference: "door back out",
  index: 0,
}, tenant)

{:ok, name} = Rooms.create_name(%{
  text: "a large, wooden door"
}, tenant)

{:ok, exit_default_description} = Rooms.create_content(%{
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
            "Theese wooden doors are fortified with a plain, iron frame. There doesn't seem to be a key hole in them, only a simple, round door knob."
          ]
        ]
      ]
    ]
  }
}, tenant)

{:ok, exit_additional_description} = Rooms.create_content(%{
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
            "The wood seems to be very old oak of specific tone and color. Wood of this type is usually found only in certain areas of King's Forrest in Cormyr."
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
  description: exit_default_description
}, tenant)

Rooms.create_exit_description(%{
  exit: exit_1,
  description: exit_additional_description
}, tenant)

# Feature

{:ok, feature} = Rooms.create_feature(%{
  reference: "door knob"
}, tenant)

{:ok, feature_name} = Rooms.create_name(%{
  text: "a door knob"
}, tenant)

{:ok, feature_description} = Rooms.create_content(%{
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
            "The door knob looks heavily scratches, as if a claw was used to grip it."
          ]
        ]
      ]
    ]
  }
}, tenant)

Rooms.create_feature_description(%{
  feature: feature,
  description: feature_description
}, tenant)

Rooms.create_exit_feature(%{
  exit: exit_1,
  feature: feature
}, tenant)
