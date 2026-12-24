extends VBoxContainer

func _ready() -> void:
	InputManager.input_mode_changed.connect(toggle_phone_buttons)

func show_phone_buttons() -> void:
	if InputManager.input_mode == InputManager.inputMode.PHONE:
		show()

func toggle_phone_buttons(input_mode:InputManager.inputMode) -> void:
	if input_mode == InputManager.inputMode.PHONE:
		show()
