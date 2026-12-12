extends InteractableBody

func interact() -> void:
	player.remove_neck_pain()
	queue_free()
