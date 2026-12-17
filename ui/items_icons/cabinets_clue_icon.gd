extends TextureRect
@export var player : Player

func _process(_delta: float) -> void:
	if player.has_cabinets_clue:
		visible = true
	else:
		visible = false
