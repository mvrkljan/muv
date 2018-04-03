alias Mudverse.Rooms

tenant = "tp"

# Rooms

{:ok, region} = Rooms.create_region(
  %{reference: "world"},
  tenant
)

{:ok, room} = Rooms.create_room(
  %{
    reference: "trap room",
    region: region
  },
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

{:ok, flooding_state} = Rooms.create_state(
  %{
    reference: "flooding",
    duration: 5,
    state_type: :standard,
    stateable: room.stateable,
    active?: true
  },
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
            "The room begins to flood slowly."
          ]
        ]
      ]
    ]
  }
  ],
  tenant
)

flooding_state = flooding_state
|> Mudverse.Repo.preload([:allowed_states, :prerequisite_states, :following_states], prefix: Triplex.to_prefix(tenant))

{:ok, flooded_state} = Rooms.create_state(
  %{
    reference: "flooded",
    duration: 5,
    state_type: :standard,
    stateable: room.stateable
  },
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
            "The room flooded completely."
          ]
        ]
      ]
    ]
  }
  ],
  tenant
)

flooded_state = flooded_state
|> Mudverse.Repo.preload([:allowed_states, :prerequisite_states, :following_states], prefix: Triplex.to_prefix(tenant))

{:ok, flooding_room_description_conditionable} = Rooms.create_conditionable(%{}, tenant);
{:ok, flooding_room_description} = Rooms.create_description(%{
  conditionable: flooding_room_description_conditionable,
  describable: room.describable,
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
            "Room is flooding."
          ]
        ]
      ]
    ]
  }
}, tenant)
{:ok, flooding_condition_set} = Rooms.create_condition_set(%{
  conditionable: flooding_room_description_conditionable
}, tenant)
{:ok, condition_state} = Rooms.create_condition_state(%{
  condition_set: flooding_condition_set,
  state: flooding_state,
  active?: true
}, tenant)

default_room_state = List.first(room.states)
|> Mudverse.Repo.preload([:allowed_states], prefix: Triplex.to_prefix(tenant))

Ecto.Changeset.change(default_room_state)
|> Ecto.Changeset.put_assoc(:allowed_states, [flooding_state])
|> Mudverse.Repo.update!(prefix: Triplex.to_prefix(tenant))

Ecto.Changeset.change(flooding_state)
|> Ecto.Changeset.put_assoc(:prerequisite_states, [default_room_state])
|> Ecto.Changeset.put_assoc(:allowed_states, [flooded_state])
|> Ecto.Changeset.put_assoc(:following_states, [flooded_state])
|> Mudverse.Repo.update!(prefix: Triplex.to_prefix(tenant))

Ecto.Changeset.change(flooded_state)
|> Ecto.Changeset.put_assoc(:prerequisite_states, [flooding_state])
|> Mudverse.Repo.update!(prefix: Triplex.to_prefix(tenant))


{:ok, room} = Rooms.create_room(
  %{
    reference: "room 2",
    region: region
  },
  ["room 2"],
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
              "A small and cosy courtyard, surrounded by a thick, wooden fence on three sides leads to a white-plastered building."
            ]
          ]
        ]
      ]
    }
  ],
  tenant
)

{:ok, room} = Rooms.create_room(
  %{
    reference: "room 3",
    region: region
  },
  ["room 3"],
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
              "A small and cosy courtyard, surrounded by a thick, wooden fence on three sides leads to a white-plastered building."
            ]
          ]
        ]
      ]
    }
  ],
  tenant
)
