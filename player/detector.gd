class_name Detector extends RayCast3D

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
	if get_collider() == null:
		current_interactable = null
	
	if get_collider() is InteractableBody and get_collider() != current_interactable:
		current_interactable = get_collider()
