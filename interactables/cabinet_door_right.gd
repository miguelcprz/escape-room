extends InteractableBody
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var is_open : bool = false

func interact() -> void:
	if not is_open:
		animation_player.play("open")
	elif is_open:
		animation_player.play_backwards("open")
