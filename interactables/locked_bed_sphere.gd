extends InteractableBody

func interact() -> void:
	player.text_manager.play_voice(TextManager.voices.BED)
