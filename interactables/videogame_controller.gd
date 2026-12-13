extends MeshInstance3D
@export var videogame : Videogame

func _process(_delta: float) -> void:
	visible = not videogame.is_active
