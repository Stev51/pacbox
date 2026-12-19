extends Control

@onready var save_button_node = $SaveButton
@onready var load_button_node = $LoadButton
@onready var status_text_node = $StatusText

func enable() -> void:
	refresh()
	visible = true

func disable() -> void:
	visible = false

func refresh() -> void:
	if PACBox.savestate.check_if_save_exists():
		
		status_text_node.text = "Existing save found"
		load_button_node.disabled = false
		
	else:
		
		status_text_node.text = "No existing save found"
		load_button_node.disabled = true

func set_status_text(new_text: String) -> void:
	status_text_node.text = new_text

func _on_save_button_pressed() -> void:
	PACBox.save_state()
	refresh()
	set_status_text("Saved your game!")

func _on_load_button_pressed() -> void:
	PACBox.load_state()
	PACBox.hide_save_menu()
