extends InteractableBody
@onready var left_door_handle: Node3D = $DoorLeftMesh/LeftDoorHandle
@export var is_open : bool = false:
	set(value):
		is_open = value
		is_open_changed.emit()
		
@onready var left_door_anim: AnimationPlayer = $LeftDoorAnim
signal is_open_changed

var handle_in : bool = false:
	set(value):
		if value == true:
			left_door_handle.show()
			handle_in = value

func interact() -> void:
	if not handle_in and not player.has_hidden_handle:
		return
	
	elif not handle_in and player.has_hidden_handle:
		handle_in = true
		player.has_hidden_handle = false
		
	elif handle_in:
		if is_open:
			left_door_anim.play_backwards("open")

		elif not is_open:
			left_door_anim.play("open")
