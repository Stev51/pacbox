# PACBox

Point-and-click game template for Godot

Last updated in Godot 4.8!

## Usage

### Template
- Make a new copy of this project folder for each new game
- The entire point-and-click system runs in `pacbox.tscn`, which can be freely disabled/enabled for outside gameplay elements
- The game is controlled through the `pacbox.gd` API which can be called in events
- Customize template values in `parameters.gd`
- Example scenes provided; play through the placeholder rooms and inspect how they work for reference

### Rooms
- Store room scenes in `res://scenes/pacbox_rooms/` (subdirectories included)
- Set the initial room in `main.gd` (or move the `PACBox.start()` call to a different part of your game)
- Basic room scenes don't have a set format, but room template scenes are provided for easy duplicating
- Attach `bounded_movement_controller.tscn` or `wrapped_movement_controller.tscn` to a room scene to provide mouse-based movement (or use the room templates)
- Room movement controllers are bounded by two Marker2D nodes placed in the scene

### Event-Based Clickers
- Instantiate `clicker.tscn` to make clicker events
- Attach a CollisionShape2D or CollisionPolygon2D to each clicker to define its clickable area
- Customize clickers with export variables (add animations, sounds, highlights, etc.)
- Clicker event IDs hook up to `events.gd`, where you define arbitrary code per event
- Story variables can be pre-defined in `flags.gd` or created during gameplay through events

### Miscellaneous
- Built-in minimalist savegame system provided (menu can be assigned to a keybind or in-world events)
