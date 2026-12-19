extends Area3D
var gift_entered : bool = false

func _on_body_entered(body: Node3D) -> void:
	if gift_entered:
		return
		
	if body is Gift:
		gift_entered = true
		var tween = create_tween()
		tween.tween_property(self,"scale",Vector3(1.5,1.5,1.5),0.5)
		await tween.finished
		queue_free.call_deferred()
