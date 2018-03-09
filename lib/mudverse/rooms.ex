defmodule Mudverse.Rooms do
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
            "A roughly carved rune of a large hand adorns the left wall of the cave entrance."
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
      title: "Mouth of a Cave",
      description:
        "Rugged, moist stone walls encircle this narrow area. A few cracks in the walls let in some light.",
      exits: [
        %{ref: "entrance", room: 1},
        %{ref: "tunnel", room: 3}
      ]
    }
  end

  def room(3) do
    %{
      id: 3,
      title: "Tunnel of Despair",
      description: "It is so dark nothing is visible.",
      exits: [
        %{ref: "cave", room: 2}
      ]
    }
  end
end
