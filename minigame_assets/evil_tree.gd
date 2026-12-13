class_name EvilTree extends CharacterBody2D

var minigame : Minigame

func _ready() -> void:
	minigame = get_parent()

func _physics_process(_delta: float) -> void:
	velocity.y = 30
	move_and_slide()

func _on_hit_box_body_entered(body: Node2D) -> void:
	if body is Snowball:
		minigame.points += 1
		body.queue_free.call_deferred()
		queue_free.call_deferred()
	
	if body is Santa:
		minigame.end_game.call_deferred()
