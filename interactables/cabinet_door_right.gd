extends InteractableBody
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var is_open : bool = false:
	set(value):
		is_open = value
		is_open_changed.emit()


signal is_open_changed
func interact() -> void:
	if not is_open:
		animation_player.play("open")
	elif is_open:
		animation_player.play_backwards("open")
