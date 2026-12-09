class_name InteractableBody extends StaticBody3D

@export var mesh : InteractableMesh
var is_highlighted : bool = false

func highlight() -> void:
	mesh.show_highlight()
	is_highlighted = true

func remove_highlight() -> void:
	mesh.hide_highlight()
	is_highlighted = false

func _unhandled_input(event: InputEvent) -> void:
	if is_highlighted == false:
		return
		
	if event.is_action_pressed("interact"):
		print("interacted")
