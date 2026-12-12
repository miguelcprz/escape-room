extends InteractableBody

func interact() -> void:
	player.has_door_key = true
	queue_free()
