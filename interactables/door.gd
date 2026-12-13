extends InteractableBody

@onready var door_anim: AnimationPlayer = $DoorAnim
@export var is_open : bool = false

func interact() -> void:
	if player.has_door_key == false:
		return
	
	if is_open == false:
		door_anim.play("open")
		player.has_door_key = false
