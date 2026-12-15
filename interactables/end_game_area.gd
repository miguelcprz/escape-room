extends Area3D
@onready var blackout: ColorRect = $"../UILayer/UI/Blackout"


func _on_body_entered(body: Node3D) -> void:
	if body is Sled:
		blackout.modulate = Color.TRANSPARENT
		blackout.show()
		var tween = create_tween()
		tween.tween_property(blackout,"modulate",Color.WHITE,10.0)
		await tween.finished
		get_tree().reload_current_scene.call_deferred()
