class_name ItemIcon extends TextureRect

var player : Player


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _process(_delta: float) -> void:
	visible = show_condition()

func show_condition() -> bool:
	return false
