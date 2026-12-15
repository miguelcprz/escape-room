extends Control
@export var player_camera : Camera3D
@export var player : Player

func _on_play_button_pressed() -> void:
	hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	player.player_anim.play("intro")
	player_camera.make_current()
	MenuManager.is_in_game = true
