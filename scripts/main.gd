extends Node2D

func _ready() -> void:
	PACBox.start("demo_room_1")
	
	PACBox.save_state()
	PACBox.load_state()
