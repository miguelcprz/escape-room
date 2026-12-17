extends Camera3D
@onready var camera_shake: AnimationPlayer = $CameraShake
@export var player : Player

func _physics_process(_delta: float) -> void:
	if not player.move_camera_enabled:
		return
	
	if player.velocity == Vector3.ZERO:
		camera_shake.pause()

		
	if player.is_in_sled:
		camera_shake.stop()
		return
	
	if player.velocity != Vector3.ZERO and not camera_shake.is_playing():
		camera_shake.play("camera_shake")

	
	
