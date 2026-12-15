extends InteractableBody
@onready var left_desk_drawer_anim: AnimationPlayer = $LeftDeskDrawerAnim
var is_open : bool = false
@onready var open_desk_drawer_sound: AudioStreamPlayer3D = $OpenDeskDrawerSound
@onready var close_desk_drawer_sound: AudioStreamPlayer3D = $CloseDeskDrawerSound

func interact() -> void:
	if not is_open:
		left_desk_drawer_anim.play("open")
		open_desk_drawer_sound.play()
		await left_desk_drawer_anim.animation_finished
		is_open = true
		
	elif is_open:
		left_desk_drawer_anim.play_backwards("open")
		close_desk_drawer_sound.play()
		await left_desk_drawer_anim.animation_finished
		is_open = false
