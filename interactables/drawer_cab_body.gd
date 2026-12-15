class_name DrawerCabBody extends InteractableBody

var is_open : bool = false:
	set(value):
		is_open = value
		is_open_changed.emit()
		
@export var anim : AnimationPlayer
@export var open_sound :AudioStreamPlayer3D
@export var close_sound : AudioStreamPlayer3D

signal is_open_changed

func interact() -> void:
	if not is_open:
		anim.play("open")
		open_sound.play()
		await anim.animation_finished
		is_open = true
		
	elif is_open:
		anim.play_backwards("open")
		close_sound.play()
		await anim.animation_finished
		is_open = false
