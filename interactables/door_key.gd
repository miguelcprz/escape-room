extends InteractableBody
@onready var key_sound: AudioStreamPlayer3D = $KeySound

func interact() -> void:
	player.has_door_key = true
	key_sound.finished.connect(queue_free,4)
	key_sound.play()
	hide()
