extends InteractableBody
@onready var left_door_handle: Node3D = $DoorLeftMesh/LeftDoorHandle
@onready var screw_in: AudioStreamPlayer3D = $ScrewIn
@onready var locked_door: AudioStreamPlayer3D = $LockedDoor

@export var is_open : bool = false:
	set(value):
		is_open = value
		is_open_changed.emit()
			
@onready var left_door_anim: AnimationPlayer = $LeftDoorAnim
signal is_open_changed
@onready var open_cabinet_door_left_sound: AudioStreamPlayer3D = $OpenCabinetDoorLeftSound
@onready var close_cabinet_door_left_sound: AudioStreamPlayer3D = $CloseCabinetDoorLeftSound

var has_open_once : bool = false


var handle_in : bool = false:
	set(value):
		if value == true:
			left_door_handle.show()
			handle_in = value
			screw_in.play()

func interact() -> void:
	if not handle_in and not player.has_hidden_handle:
		locked_door.play()
		return
	
	elif not handle_in and player.has_hidden_handle:
		handle_in = true
		player.has_hidden_handle = false
		
	elif handle_in:
		if is_open:
			left_door_anim.play_backwards("open")
			close_cabinet_door_left_sound.play()
			
		elif not is_open:
			left_door_anim.play("open")
			open_cabinet_door_left_sound.play()
			
			if not has_open_once:
				has_open_once = true
				await get_tree().create_timer(1.0,false).timeout
				player.text_manager.play_voice(TextManager.voices.WHAT)
