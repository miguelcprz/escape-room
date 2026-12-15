class_name CodeWheel extends InteractableBody
@onready var wheel_sound: AudioStreamPlayer3D = $WheelSound

const NUMBER_POS = [0,36,72,108,144,180,216,252,288,324]
var current_pos : int = 0
signal changed_pos

func interact() -> void:
	wheel_sound.play()
	if current_pos < 9:
		current_pos += 1
	else:
		current_pos = 0
	
	var tween = create_tween()
	tween.tween_property(self,"rotation_degrees:x",NUMBER_POS[current_pos],0.2)
	await tween.finished
	changed_pos.emit()
