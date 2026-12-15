extends InteractableBody
@onready var pill_sound: AudioStreamPlayer3D = $"../PillSound"

func interact() -> void:
	player.remove_neck_pain()
	pill_sound.play()
	queue_free()
