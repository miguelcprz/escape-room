extends InteractableBody
@onready var cabinet_code: MeshInstance3D = $"../../Cube_045/CabinetCode"

func interact() -> void:
	cabinet_code.show()
	queue_free()
