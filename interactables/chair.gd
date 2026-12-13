extends InteractableBody
@export var look_at_object : Node3D
var is_in_zoom
@export var videogame : Videogame

func interact() -> void:
	player.zoom_camera(look_at_object,self.global_position+Vector3(0,0.8,0.2))
	is_in_zoom = true
	videogame.videogame_collision.disabled = false
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("cancel") and is_in_zoom:
		player.reset_camera()
		is_in_zoom = false
		videogame.videogame_collision.disabled = true
