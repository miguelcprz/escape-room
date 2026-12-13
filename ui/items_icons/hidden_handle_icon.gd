extends ItemIcon

func _process(_delta: float) -> void:
	visible = player.has_hidden_handle
