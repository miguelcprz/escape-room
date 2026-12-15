extends InteractableBody

@export var rolled_rug : MeshInstance3D
@onready var rug_sound: AudioStreamPlayer3D = $"../RolledRug/RugSound"


func interact() -> void:
	rug_sound.play()
	rolled_rug.show()
	queue_free()
