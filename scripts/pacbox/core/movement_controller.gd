extends Node2D

@onready var parent: Node2D

func _ready() -> void:
	
	# Set & verify parent node
	parent = get_parent() as Node2D
	if not parent:
		print("ERROR: Movement controller instantiated with invalid parent! Parent should be Node2D or descendent. Movement will be disabled in current room.")
	
	# Set movement bounds
	pass

func _physics_process(delta: float) -> void:
	if parent:
		var move_speed = get_move_speed(delta)
		move_room(move_speed)

func get_move_speed(delta: float) -> float:
	
	var viewport_x := get_viewport_rect().size.x
	var mouse_x = get_viewport().get_mouse_position().x
	
	var left_percent = clampf(inverse_lerp(PACBox.params.SCREEN_DETECT_PERCENT, 0.0, mouse_x / viewport_x), 0.0, 1.0)
	var right_percent = clampf(inverse_lerp(1.0 - PACBox.params.SCREEN_DETECT_PERCENT, 1.0, mouse_x / viewport_x), 0.0, 1.0)
	var move_speed = (left_percent - right_percent) * PACBox.params.MAX_SCREEN_MOVE_SPEED * delta
	
	return move_speed

func move_room(move_speed: float) -> void:
	parent.position.x += move_speed
