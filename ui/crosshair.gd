extends Label
@export var detector : RayCast3D
@export var camera : Camera3D

func _process(_delta: float) -> void:
	if not detector.get_collider():
		global_position = get_viewport_rect().get_center() - size/2
		return
		
	global_position = camera.unproject_position(
		detector.get_collision_point()
		) - size/2
