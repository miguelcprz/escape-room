extends InteractableBody

@onready var door_anim: AnimationPlayer = $DoorAnim
@export var is_open : bool = false
var has_seen_note : bool = false
@onready var locked_door_sound: AudioStreamPlayer3D = $LockedDoorSound
@onready var open_door_sound: AudioStreamPlayer3D = $OpenDoorSound

func interact() -> void:
	if not has_seen_note:
		player.text_manager.play_voice(TextManager.voices.DOOR)
		has_seen_note = true
		
	if player.has_door_key == false and is_open == false:
		locked_door_sound.play()
		return
	
	if player.has_door_key == false:
		return
	
	if is_open == false:
		door_anim.play("open")
		open_door_sound.play()
		player.has_door_key = false
