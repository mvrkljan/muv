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

# States Types

{:ok, common_state_type} = Rooms.create_state_type(%{
  name: "common"
}, tenant);

{:ok, global_state_type} = Rooms.create_state_type(%{
  name: "global"
}, tenant);

{:ok, exit_state_type} = Rooms.create_state_type(%{
  name: "exit"
}, tenant);

# Rooms

{:ok, room} = Rooms.create_room(
  %{reference: "trap room"},
  ["\"The Turning Point\" Tavern Courtyard"],
  [
    %{
      "version": "0.3.1",
      "atoms": [
        [
          "feature-atom",
          "a small sign",
          %{
            "id": 1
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
              "A small and cosy courtyard, surrounded by a thick, wooden fence on three sides leads to a white-plastered building. "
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
              " hangs just above the front door, roughly shaped as a letter \"T\". Small, empty barrels are spread all over the place, covering the few patches of grass that haven't been run down by foot trafic in the area."
            ]
          ]
        ]
      ]
    }
  ],
  tenant
)

{:ok, exit} = Rooms.create_exit(
  %{
    reference: "front door",
    index: 0,
    room: room
  },
  ["front door"],
  [
    %{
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
            "Sturdy old door, fortified with an iron frame. A small, round window with thick, frosted glass reveals light coming from the room on the other side."
          ]
        ]
      ]
    ]
  }
  ],
  tenant
)

room = Rooms.get_room! room.id, tenant

{:ok, feature} = Rooms.create_feature(
  %{
    reference: "sign",
    index: 0,
    parent_featurable: room.featurable
  },
  ["a small sign"],
  [
    %{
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
            "Shaped as a thick letter \"T\", the sign depicts a man standing on the edge of a road. It has seen better days, as the colors are faded and barely visible. On top of the sign, white letters spell out \"Turning Point\"."
          ]
        ]
      ]
    ]
  }
  ],
  tenant
)
