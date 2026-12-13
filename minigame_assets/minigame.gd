class_name Minigame extends Node2D
@onready var spawn_pos_1: Marker2D = $SpawnPos1
@onready var spawn_pos_2: Marker2D = $SpawnPos2
@onready var spawn_pos_3: Marker2D = $SpawnPos3
@onready var score_label: Label = $CanvasLayer/ScoreLabel
var is_gameover : bool = false
@onready var minigame_over: Node2D = $CanvasLayer/MinigameOver


@onready var santa: Santa = $Santa

const EVIL_TREE = preload("uid://bertj5pc3hqrg")

var points : int = 0

func _process(_delta: float) -> void:
	score_label.text = "SCORE %08d"%points

func _on_evil_tree_spawn_timer_timeout() -> void:
	if is_gameover:
		return
		
	var new_tree : EvilTree = EVIL_TREE.instantiate()
	new_tree.position = [spawn_pos_1,spawn_pos_2,spawn_pos_3].pick_random().position
	add_child(new_tree)

func end_game() -> void:
	is_gameover = true
	santa.queue_free()
	minigame_over.show()
	for tree in get_tree().get_nodes_in_group("evil_tree"):
		tree.queue_free()


func _on_minigame_over_area_area_entered(_area: Area2D) -> void:
	end_game.call_deferred()
