class_name WheelProtection extends InteractableBody
var is_in_zoom : bool = false
var is_open : bool = false
@export var col : CollisionShape3D


func interact() -> void:
	if is_open:
		return
		
	player.zoom_camera(self,global_position+Vector3(0,0.2,-0.15))
	is_in_zoom = true
	col.disabled = true
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("cancel") and is_in_zoom:
		player.reset_camera()
		is_in_zoom = false
		col.disabled = false
