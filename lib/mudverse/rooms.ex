defmodule Mudverse.Rooms.DB do
  def room(1) do
    %{
      id: 1,
      title: "Entrance to a Cave",
      description:
        "A small, barely lit alcove seems to be leading off into the darkness. A rune is engraved on the entrance edge.",
      exits: [
        %{ref: "cave", room: 2}
      ],
      points_of_interest: [
        %{
          name: "rune",
          description:
            "A roughly carved rune of a large hand adorns the left wall of the cave entrance. It seems to be a regular human sized hand. On closer inspection, you see the stone close to the rune is slightly smoother than elsewhere.",
          commands: [
            touch:
              "The rune glows slightly as you touch it and a quiet hum resonates in your ears. You find it hard to explain, but something beckons you enter the cave."
          ]
        }
      ],
      objects: [
        %{
          name: "large, sharp rock",
          description:
            "A large, moss-covered, sharp rock shaped like a rough, flat oval. Some of the edges look extremely sharp."
        }
      ]
    }
  end

  def room(2) do
    %{
      id: 2,
      title: "A Hollowed Alcove",
      description:
        "As you enter from the shadows, you arrive in a dark and foreboding alcove. From all directions you hear the protruding screams of the tortured souls that reside here. A dim light flickers in the distance as you see the silhouettes of large beastly humanoids stammering silently.",
      exits: [
        %{ref: "entrance", room: 1},
        %{ref: "tunnel", room: 3}
      ]
    }
  end

  def room(3) do
    %{
      id: 3,
      title: "Monster's Lair",
      description:
        "More Hyrulian fables decorate this chamber, including a large painting in the corner that depicts the creation of the three Triforces. You may proceed west or south from here.",
      exits: [
        %{ref: "cave", room: 2}
      ]
    }
  end
end
