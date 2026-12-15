class_name Videogame extends InteractableBody
@onready var sub_viewport: SubViewport = $TVScreenMesh/SubViewport
const MINIGAME = preload("uid://drj34w5sdqiml")
var current_game : Minigame
var is_active : bool = false
@onready var videogame_collision: CollisionShape3D = $VideogameCollision
@onready var controller_tap: AudioStreamPlayer3D = $ControllerTap

func interact() -> void:
	if current_game or is_active or videogame_collision.disabled:
		return
	
	mesh.hide_highlight()
	is_active = true
	current_game = MINIGAME.instantiate()
	sub_viewport.add_child(current_game)
	videogame_collision.disabled = true
	controller_tap.play()

func _input(event: InputEvent) -> void:
	if is_active and current_game and event.is_action_pressed("interact"):
		controller_tap.play()
	
	if is_active and event.is_action_pressed("cancel") and current_game:
		current_game.queue_free()
		is_active = false
	
	
