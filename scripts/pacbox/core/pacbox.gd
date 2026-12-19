extends Node2D

@onready var params = Parameters.new()
@onready var events = Events.new()
@onready var flags = Flags.new()
@onready var savestate = SaveState.new()

@onready var room_node = $Room
@onready var save_menu_node = $SaveMenu

var current_room_path: String = ""

var paused = false
var hoverable = true
var idle = true

func _ready() -> void:
	
	var viewport = get_viewport()
	viewport.physics_object_picking_first_only = false
	viewport.physics_object_picking_sort = true
	
	Dialogic.timeline_started.connect(_on_timeline_started)
	Dialogic.timeline_ended.connect(_on_timeline_ended)
	
	hide_save_menu()
	disable()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("save_menu"):
			toggle_save_menu()

func start(room_id: String) -> void:
	if switch_room(room_id):
		enable()
	else:
		print("ERROR: PACBox not starting (invalid room ID).")

func enable() -> void:
	visible = true

func disable() -> void:
	visible = false

func show_save_menu() -> void:
	if idle:
		hoverable = false
		paused = true
		save_menu_node.enable()

func hide_save_menu() -> void:
	save_menu_node.disable()
	paused = false
	hoverable = true

func toggle_save_menu() -> void:
	if save_menu_node.visible:
		hide_save_menu()
	else:
		show_save_menu()

func call_event(id: String) -> void:
	events.call_event(id)

func get_flag(key: String):
	if key in flags.flags:
		return flags.flags[key]
	else:
		print("ERROR: Accessed invalid story flag \"" + key + "\". Returning NULL as a default value.")
		return null

# Returns true if flag already existed
func set_flag(key: String, val) -> bool:
	var ret_val = (key in flags.flags)
	flags.flags[key] = val
	return ret_val

func play_global_sound(sound: AudioStream, volume_db: float = 0.0) -> void:
	
	var player = AudioStreamPlayer.new()
	player.stream = sound
	player.volume_db = volume_db
	add_child(player)
	
	player.finished.connect(player.queue_free)
	player.play()

func fade_to_room(id: String) -> bool:
	
	hoverable = false
	idle = false
	
	FadeScreen.fade_out()
	await FadeScreen.fade_out_finished
	
	var result = switch_room(id)
	
	FadeScreen.fade_in()
	await FadeScreen.fade_in_finished
	
	hoverable = true
	if not is_dialog_active():
		idle = true
	
	return result

func switch_room(id: String) -> bool:
	
	var path_name = find_path("res://scenes/pacbox_rooms/", id)
	if not path_name:
		print("ERROR: Attempted to switch to a nonexistent room scene: " + id)
		return false
	
	current_room_path = path_name
	var new_room = load(path_name).instantiate()
	
	for child in room_node.get_children():
		child.queue_free()
	room_node.add_child(new_room)
	
	return true

func find_path(base: String, id: String) -> String:
	return find_path_recurse(base, id + ".tscn")

func find_path_recurse(base: String, id: String) -> String:
	
	if ResourceLoader.exists(base + id):
		return base + id
	
	for file in ResourceLoader.list_directory(base):
		if file.ends_with('/'):
			var result = find_path_recurse(base + file, id)
			if result:
				return result
	
	return ""

func queue_dialog(id: String) -> void:
	Dialogic.start(id)

func is_dialog_active() -> bool:
	return (Dialogic.current_timeline != null)

func _on_timeline_started() -> void:
	idle = false

func _on_timeline_ended() -> void:
	if not FadeScreen.showing():
		idle = true

func save_state() -> void:
	savestate.save_state()

func load_state() -> void:
	
	savestate.load_state()
	
	if current_room_path:
		fade_to_room(current_room_path)
	else:
		print("ERROR: Loaded blank room path; skipping fade")

func load_state_no_fade() -> void:
	
	savestate.load_state()
	
	if current_room_path:
		switch_room(current_room_path)
	else:
		print("ERROR: Loaded blank room path; skipping switch")
