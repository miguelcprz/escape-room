extends InteractableBody

@export var rolled_rug : MeshInstance3D

func interact() -> void:
	rolled_rug.show()
	queue_free()
