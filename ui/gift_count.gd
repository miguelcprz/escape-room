class_name GiftCount extends HBoxContainer

@onready var gifts_icon: TextureRect = $GiftsIcon
@onready var gift_count_label: Label = $GiftCountLabel
@export var player : Player

func _process(_delta: float) -> void:
	if not player.is_in_sled:
		return
	
	visible = true

var gift_amount : int = 0:
	set(value):
		gift_amount = value
		gift_count_label.text = "x%d"%value

func increase_count() -> void:
	gift_amount += 1
	var tween = create_tween()
	tween.tween_property(self,"offset_transform_scale",Vector2(1.5,1.5),0.2)
	tween.tween_property(self,"offset_transform_scale",Vector2(1.0,1.0),0.2)
