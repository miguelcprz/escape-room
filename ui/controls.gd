extends RichTextLabel

func _ready() -> void:
	InputManager.input_mode_changed.connect(_set_prompts)

func _set_prompts(input_mode:InputManager.inputMode) -> void:
	if input_mode == InputManager.inputMode.MOUSE:
		text = "menu (Enter)
interagir  [img=15]uid://b6ug8d8002d5w[/img] / E
cancelar  [img=15]uid://du6i2s80h05ww[/img] / Q"

	elif input_mode == InputManager.inputMode.JOYSTICK:
		text = "interagir (A)
		cancelar (B)"
	
	elif input_mode == InputManager.inputMode.PHONE:
		text = "menu [img=15]uid://bgesjndqnun2w[/img]
interagir  [img=15]uid://dcthlrrpewit4[/img]
cancelar  [img=15]uid://nboxlekdhwhy[/img]"
