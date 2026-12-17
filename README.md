# PACBox

Point-and-click game template for Godot

Last updated in Godot 4.8!

## Usage

- Copy to a new project for each new game
- Store room scenes in `res://scenes/pacbox_rooms/`
- Room scenes don't have a set format, but `room_template.tscn` is provided for easy duplicating
- Instantiate `clicker.tscn` to make clicker events
- Place all clickers as children of the `Clickers` node in the room scene
- Attach a CollisionShape2D or CollisionPolygon2D to each clicker to define its clickable area
- Customize clickers with export variables
- Clicker event IDs hook up to `events.gd`, where you can define actions that call on the `pacbox.gd` API
- Examples provided; play through the placeholder rooms and inspect how they work for reference

More detailed usage instructions to come at some point
