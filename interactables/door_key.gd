extends InteractableBody
@onready var key_sound: AudioStreamPlayer3D = $KeySound
@onready var key_collision: CollisionShape3D = $KeyCollision

func interact() -> void:
	player.has_door_key = true
	key_sound.finished.connect(queue_free,4)
	key_sound.play()
	hide()


func _on_wheel_lock_opened() -> void:
	key_collision.disabled = false
