extends InteractableBody
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var is_open : bool = false:
	set(value):
		is_open = value
		is_open_changed.emit()


@onready var open_cabinet_door_right_sound: AudioStreamPlayer3D = $OpenCabinetDoorRightSound
@onready var close_cabinet_door_right_sound: AudioStreamPlayer3D = $CloseCabinetDoorRightSound

signal is_open_changed
func interact() -> void:
	if not is_open:
		animation_player.play("open")
		open_cabinet_door_right_sound.play()

		
	elif is_open:
		animation_player.play_backwards("open")
		close_cabinet_door_right_sound.play()
