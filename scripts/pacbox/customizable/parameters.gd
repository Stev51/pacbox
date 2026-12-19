class_name Parameters

#--- META VARIABLES ---#

# Savestate file location
# Default: "user://state.sav"
const save_location: String = "user://state.sav"

#--- SCREEN MOVEMENT VARIABLES ---#

# How fast should the screen move when the mouse is at the borders?
# Default: 500
const MAX_SCREEN_MOVE_SPEED: int = 500

# What percentage of the screen (starting at the borders) should act as
# movement input from the mouse?
# Treat 0.5 (50%) as the maximum and 0.0 (0%) as the minimum; other values will
# have unintended behavior
# Default: 0.2 (20%)
const SCREEN_DETECT_PERCENT: float = 0.2
