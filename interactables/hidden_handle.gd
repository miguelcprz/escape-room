extends InteractableBody
@onready var hidden_handle_anim: AnimationPlayer = $HiddenHandleAnim

@export var has_spinned : bool = false

func interact() -> void:
	if not has_spinned:
		hidden_handle_anim.play("get")
	
	elif has_spinned:
		player.has_hidden_handle = true
		queue_free()
