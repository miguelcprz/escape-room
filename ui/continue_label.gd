extends Label

func _ready() -> void:
	if InputManager.input_mode == InputManager.inputMode.PHONE:
		text = ""
