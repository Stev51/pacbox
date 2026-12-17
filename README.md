# PACBox

Point-and-click game template for Godot

Last updated in Godot 4.8!

## Usage

- Copy to a new project for each new game
- Store room scenes in `res://scenes/pacbox_rooms/` (subdirectories included)
- Set the initial room in `main.gd`
- Basic room scenes don't have a set format, but room template scenes are provided for easy duplicating
- Attach `bounded_movement_controller.tscn` or `wrapped_movement_controller.tscn` to a room scene to provide mouse-based movement (or use the room templates)
- Instantiate `clicker.tscn` to make clicker events
- Attach a CollisionShape2D or CollisionPolygon2D to each clicker to define its clickable area
- Customize clickers with export variables
- Clicker event IDs hook up to `events.gd`, where you can define actions that call on the `pacbox.gd` API
- Story variables can be pre-defined in `flags.gd` or created during gameplay through events
- Customize values in `parameters.gd`
- Examples provided; play through the placeholder rooms and inspect how they work for reference

More detailed usage instructions to come at some point
