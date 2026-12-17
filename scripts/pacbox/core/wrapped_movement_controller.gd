extends Node2D

var valid: bool = true

@export var left_bound: Marker2D
@export var right_bound: Marker2D

@onready var parent: Node2D

var bound_diff: int

var left_dupe: Node2D
var right_dupe: Node2D

func _ready() -> void:
	
	# Set & verify parent node
	parent = get_parent() as Node2D
	if not parent:
		valid = false
		print("ERROR: Movement controller instantiated with invalid parent! Parent should be Node2D or descendent. Movement will be disabled in current room.")
	
	# Verify bounds
	if not left_bound or not right_bound:
		valid = false
		print("ERROR: One or both boundaries not assigned for wrapped movement controller! Movement will be disabled in current room.")
	
	# Set up duplicates
	if valid:
		bound_diff = abs(right_bound.position.x - left_bound.position.x)
		create_duplicate_rooms.call_deferred()

func create_duplicate_rooms() -> void:
	
	left_dupe = create_duplicate_room("Left")
	right_dupe = create_duplicate_room("Right")
	
	parent.add_child(left_dupe)
	left_dupe.position.x = -bound_diff
	
	parent.add_child(right_dupe)
	right_dupe.position.x = bound_diff

func create_duplicate_room(name_append: String) -> Node2D:
	
	var dupe = parent.duplicate()
	
	var self_copy := dupe.get_node(parent.get_path_to(self))
	self_copy.get_parent().remove_child(self_copy)
	self_copy.free()
	
	dupe.name += name_append
	
	return dupe

func _physics_process(delta: float) -> void:
	if valid:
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
	
	var new_pos = parent.position.x + move_speed
	
	var left_bound_pos = new_pos + left_bound.position.x
	if left_bound_pos > get_viewport_rect().size.x:
		print("LEFT  ", Time.get_ticks_msec())
		new_pos -= bound_diff
	
	var right_bound_pos = new_pos + right_bound.position.x
	if right_bound_pos < 0:
		print("RIGHT ", Time.get_ticks_msec())
		new_pos += bound_diff
	
	parent.position.x = new_pos
