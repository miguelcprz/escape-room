class_name Santa extends CharacterBody2D
var speed = 50
const SNOWBALL = preload("uid://c2spxse85sm0x")

func _physics_process(_delta: float) -> void:
	var dir : float = Input.get_axis("left","right")
	velocity.x = dir*speed
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		var snowball: Snowball = SNOWBALL.instantiate()
		get_parent().add_child(snowball)
		snowball.global_position = global_position + Vector2(9,-9)
		snowball.velocity = Vector2(0,-100)
