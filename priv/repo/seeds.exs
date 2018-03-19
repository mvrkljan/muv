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

tenant = "tp"

# States

{:ok, common_state_type} = Rooms.create_state_type(%{
  name: "common"
}, tenant);

{:ok, global_state_type} = Rooms.create_state_type(%{
  name: "global"
}, tenant);

{:ok, exit_state_type} = Rooms.create_state_type(%{
  name: "exit"
}, tenant);

{:ok, default_state_1} = Rooms.create_state(%{
  name: "default",
  state_type: global_state_type
}, tenant);

{:ok, exit_closed_state_1} = Rooms.create_state(%{
  name: "closed",
  state_type: exit_state_type
}, tenant);

{:ok, exit_open_state_1} = Rooms.create_state(%{
  name: "open",
  state_type: exit_state_type
}, tenant);

{:ok, flooding_state} = Rooms.create_state(%{
  name: "flooding",
  state_type: common_state_type
}, tenant);

{:ok, flooded_state} = Rooms.create_state(%{
  name: "flooded",
  state_type: common_state_type
}, tenant);

# Rooms

{:ok, room} = Rooms.create_room(%{
  reference: "trap room"
}, tenant);

Rooms.create_room_state(%{
  room: room,
  state: default_state_1
}, tenant)

Rooms.create_room_state(%{
  room: room,
  state: flooding_state
}, tenant)

Rooms.create_room_state(%{
  room: room,
  state: flooded_state
}, tenant)

Rooms.create_state_allowed_state(%{
  parent: default_state_1,
  state: flooding_state
}, tenant)

Rooms.create_state_allowed_state(%{
  parent: flooding_state,
  state: flooded_state
}, tenant)

Rooms.create_state_allowed_state(%{
  parent: flooded_state,
  state: default_state_1
}, tenant)

Rooms.create_state_prerequisite_state(%{
  parent: flooding_state,
  state: default_state_1
}, tenant)

Rooms.create_state_prerequisite_state(%{
  parent: flooded_state,
  state: flooding_state
}, tenant)

Rooms.create_state_prerequisite_state(%{
  parent: default_state_1,
  state: flooding_state
}, tenant)

Rooms.create_room_active_state(%{
  room: room,
  state: default_state_1
}, tenant)

# Room Content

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

# Exit Feature

{:ok, feature} = Rooms.create_feature(%{
  reference: "door knob"
}, tenant)

{:ok, feature_name} = Rooms.create_name(%{
  text: "a door knob"
}, tenant)

Rooms.create_feature_name(%{
  feature: feature,
  name: feature_name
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

# Room Feature

{:ok, feature} = Rooms.create_feature(%{
  reference: "pedestal"
}, tenant)

{:ok, feature_name} = Rooms.create_name(%{
  text: "a pedestal"
}, tenant)

Rooms.create_feature_name(%{
  feature: feature,
  name: feature_name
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
            "Made of pure gold, the pedestal is roughly two feet tall and one feet wide. A gem-encrusted button is placed in the center of the pedestal's head."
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

Rooms.create_room_feature(%{
  room: room,
  feature: feature
}, tenant)

{:ok, default_description} = Rooms.create_content(%{
  body: %{
    "version": "0.3.1",
    "atoms": [
      [
        "feature-atom",
        "a pedestal",
        %{
          "id": feature.id
        }
      ]
    ],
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
            "Large, engraved symbols adorn the high walls of this room, stretching from floor to ceiling. In the middle of the room sits "
          ],
          [
            1,
            [],
            0,
            0
          ],
          [
            0,
            [],
            0,
            " with what looks like a golden button on top of it."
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
