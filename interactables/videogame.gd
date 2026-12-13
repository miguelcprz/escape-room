class_name Videogame extends InteractableBody
@onready var sub_viewport: SubViewport = $TVScreenMesh/SubViewport
const MINIGAME = preload("uid://drj34w5sdqiml")
var current_game : Minigame
var is_active : bool = false
@onready var videogame_collision: CollisionShape3D = $VideogameCollision

func interact() -> void:
	is_active = true
	current_game = MINIGAME.instantiate()
	sub_viewport.add_child(current_game)
	videogame_collision.disabled = true

func _input(event: InputEvent) -> void:
	if is_active and event.is_action_pressed("cancel") and current_game:
		current_game.queue_free()
		is_active = false
		
