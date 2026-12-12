class_name InteractableBody extends StaticBody3D

@export var mesh : InteractableMesh
var is_highlighted : bool = false
var player : Player

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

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
		interact()

func interact() -> void:
	print("not defined")
