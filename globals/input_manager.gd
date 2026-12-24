extends Node

signal input_mode_changed

func _ready() -> void:
	if OS.has_feature("web_android") or OS.has_feature("web_ios"):
		input_mode = inputMode.PHONE
	
	else:
		input_mode = inputMode.MOUSE

enum inputMode {MOUSE,JOYSTICK,PHONE}

@export var input_mode : inputMode = inputMode.PHONE:
	set(value):
		input_mode = value
		input_mode_changed.emit(input_mode)

func _input(event: InputEvent) -> void:
	if event is InputEventMouse or event is InputEventKey:
		input_mode = inputMode.MOUSE
	
	if event is InputEventJoypadButton or event is InputEventJoypadMotion:
		input_mode = inputMode.JOYSTICK
	
	if event is InputEventScreenTouch:
		input_mode = inputMode.PHONE
