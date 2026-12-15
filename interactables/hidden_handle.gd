extends InteractableBody
@onready var hidden_handle_anim: AnimationPlayer = $HiddenHandleAnim
@onready var get_handle_sound: AudioStreamPlayer3D = $"../../GetHandleSound"

@export var has_spinned : bool = false
@onready var screw_sound: AudioStreamPlayer3D = $ScrewSound

func interact() -> void:
	if not has_spinned:
		hidden_handle_anim.play("get")
		screw_sound.play()
	
	elif has_spinned:
		player.has_hidden_handle = true
		get_handle_sound.play()
		queue_free()
