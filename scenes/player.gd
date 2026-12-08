extends CharacterBody3D

@export var camera : Camera3D
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var move_speed : float = 3.0
var acceleration : float = 10.0
var _camera_input_direction := Vector2.ZERO
@export_range(0.0, 1.0) var mouse_sensitivity := 0.25


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_move_camera(event)

func _physics_process(delta: float) -> void:
	_move_player(delta)
	_control_camera(delta)

func _move_player(delta:float) -> void:
	var raw_input: Vector2 = Input.get_vector("left","right","forward","back")
	var forward : Vector3 = camera.global_basis.z
	var right : Vector3 = camera.global_basis.x
	var move_direction : Vector3 = forward * raw_input.y + right * raw_input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()
	velocity = velocity.move_toward(move_direction * move_speed, acceleration * delta)
	move_and_slide()

func _move_camera(event:InputEvent) -> void:

	var mouse_event = event as InputEventMouseMotion
	_camera_input_direction = mouse_event.screen_relative * mouse_sensitivity

func _control_camera(delta: float) -> void:
	camera.rotation.x += +_camera_input_direction.y * delta
	camera.rotation.x = clamp(camera.rotation.x, -PI/10,PI/10.0)
	camera.rotation.y -= _camera_input_direction.x * delta
	_camera_input_direction = Vector2.ZERO
