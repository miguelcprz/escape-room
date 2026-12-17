class_name Detector extends RayCast3D
@export var camera : Camera3D
@export var general_detector : RayCast3D

var current_interactable : InteractableBody:
	set(body):
		if current_interactable != null:
			current_interactable.remove_highlight()
				
		if body != null:
			body.highlight()
			current_interactable = body
		
		if body == null:
			if current_interactable != null:
				current_interactable.remove_highlight()
				
			current_interactable = null

func _physics_process(_delta: float) -> void:
	
	if get_collider() == null or get_collider() is not InteractableBody:
		current_interactable = null
		return
		
	if get_collider() is InteractableBody:
		current_interactable = get_collider()
		return

		
