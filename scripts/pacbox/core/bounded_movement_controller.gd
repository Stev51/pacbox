extends Node2D

@export var left_bound: Marker2D
@export var right_bound: Marker2D

@onready var parent: Node2D

func _ready() -> void:
	
	# Set & verify parent node
	parent = get_parent() as Node2D
	if not parent:
		print("ERROR: Movement controller instantiated with invalid parent! Parent should be Node2D or descendent. Movement will be disabled in current room.")

func _physics_process(delta: float) -> void:
	if parent and not PACBox.paused:
		var move_speed = _get_move_speed(delta)
		_move_room(move_speed)

func _get_move_speed(delta: float) -> float:
	
	var viewport_x := get_viewport_rect().size.x
	var mouse_x = get_viewport().get_mouse_position().x
	
	var left_percent = clampf(inverse_lerp(PACBox.params.SCREEN_DETECT_PERCENT, 0.0, mouse_x / viewport_x), 0.0, 1.0)
	var right_percent = clampf(inverse_lerp(1.0 - PACBox.params.SCREEN_DETECT_PERCENT, 1.0, mouse_x / viewport_x), 0.0, 1.0)
	var move_speed = (left_percent - right_percent) * PACBox.params.MAX_SCREEN_MOVE_SPEED * delta
	
	return move_speed

func _move_room(move_speed: float) -> void:
	
	var new_pos = parent.position.x + move_speed
	
	if left_bound:
		if new_pos > -left_bound.position.x:
			new_pos = -left_bound.position.x
	
	if right_bound:
		var viewport_x := get_viewport_rect().size.x
		if new_pos - viewport_x < -right_bound.position.x:
			new_pos = viewport_x - right_bound.position.x
	
	parent.position.x = new_pos
