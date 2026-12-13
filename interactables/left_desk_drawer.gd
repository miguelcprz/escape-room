extends InteractableBody
@onready var left_desk_drawer_anim: AnimationPlayer = $LeftDeskDrawerAnim
var is_open : bool = false

func interact() -> void:
	if not is_open:
		left_desk_drawer_anim.play("open")
		await left_desk_drawer_anim.animation_finished
		is_open = true
		
	elif is_open:
		left_desk_drawer_anim.play_backwards("open")
		await left_desk_drawer_anim.animation_finished
		is_open = false
