extends Control
@export var player : Player
@onready var invert_axis_check_box: CheckBox = $PanelContainer/VBoxContainer/HBoxContainer/Values/InvertAxisCheckBox
@onready var mouse_sens_slider: HSlider = $PanelContainer/VBoxContainer/HBoxContainer/Values/MouseSensSlider

func _ready() -> void:
	mouse_sens_slider.set_value_no_signal(player.mouse_sensitivity)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = !get_tree().paused
		if get_tree().paused == true and InputManager.input_mode == InputManager.inputMode.MOUSE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else: Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(_delta: float) -> void:
	visible = get_tree().paused

func _on_invert_axis_check_box_pressed() -> void:
	if invert_axis_check_box.button_pressed:
		player.flipped_vertical = true
		invert_axis_check_box.text = "ligado"
	
	else:
		player.flipped_vertical = false
		invert_axis_check_box.text = "desligado"


func _on_mouse_sens_slider_value_changed(value: float) -> void:
	player.mouse_sensitivity = value
