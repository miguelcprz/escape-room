extends Area3D
var gift_entered : bool = false
var gift_count : GiftCount
@onready var mesh: MeshInstance3D = $MeshInstance3D
@onready var sparkle_sound: AudioStreamPlayer = $SparkleSound
var sled : Sled

func _ready() -> void:
	mesh.hide()
	gift_count = get_tree().get_first_node_in_group("gift_count")
	sled = get_tree().get_first_node_in_group("sled")
	sled.is_in_sky.connect(pop_up)
func _on_body_entered(body: Node3D) -> void:
	if gift_entered:
		return
		
	if body is Gift:
		gift_entered = true
		sparkle_sound.finished.connect(queue_free)
		sparkle_sound.play()
		gift_count.increase_count()
		var tween = create_tween()
		tween.tween_property(mesh,"scale",Vector3(5,5,5),0.5)
		await tween.finished
		mesh.hide()
		
func pop_up() -> void:
	mesh.scale = Vector3.ZERO
	mesh.show()
	var tween = create_tween()
	tween.tween_property(mesh,"scale",Vector3.ONE,0.5).set_trans(Tween.TRANS_BOUNCE)
