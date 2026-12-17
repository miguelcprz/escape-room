extends AudioStreamPlayer
@export var player : Player
@export var ray : RayCast3D
@onready var timer: Timer = $Timer

func _physics_process(_delta: float) -> void:
	if player.is_in_sled:
		stop()
		return
		
	if player.velocity != Vector3.ZERO and not ray.is_colliding():
		if not playing and timer.is_stopped():
			play()
			timer.start()
			
