class_name Gift extends RigidBody3D

var can_move : bool = false
const SPEED = 30
var dir : Vector3

func _ready() -> void:
	freeze = true

func launch(direction:Vector3) -> void:
	dir = direction.normalized()
	freeze = false
	linear_velocity = dir*SPEED*-1
	angular_velocity = Vector3(randf_range(0,1)*4,randf_range(0,1)*4,randf_range(0,1)*4)
	can_move = true
	var timer : SceneTreeTimer = get_tree().create_timer(10,false)
	timer.timeout.connect(queue_free)

func _physics_process(_delta: float) -> void:
	if not can_move:
		return
