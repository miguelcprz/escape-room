class_name Player extends CharacterBody3D
@export var woosh_sound : AudioStreamPlayer
@export var text_manager : TextManager
@export var player_anim : AnimationPlayer
@onready var pain_anim: AnimationPlayer = $"../UILayer/PainVignette/PainAnim"

const GIFT_01 = preload("uid://fhvsrvsy6sp7")
const GIFT_02 = preload("uid://bes2662pv4d0p")
const GIFT_03 = preload("res://interactables/gift_03.tscn")
const GIFT_04 = preload("res://interactables/gift_04.tscn")
const GIFT_05 = preload("res://interactables/gift_05.tscn")

const GIFTS = [GIFT_01,GIFT_02,GIFT_03,GIFT_04,GIFT_05]

@export var world : Node3D

@export var camera : Camera3D
@export var camera_hold : Node3D
var move_speed : float = 1.5
var acceleration : float = 10.0
var _camera_input_direction := Vector2.ZERO
var initial_cam_hold_transform : Transform3D
@export var move_enabled : bool = false
@export var move_camera_enabled : bool = false
var has_neck_pain : bool = true
var lower_cam_clamp : float
var high_cam_clamp : float
var is_camera_focus : bool = false
var is_in_sled : bool = false


const PAIN_HIGH_CLAMP = PI/3
const PAIN_LOWER_CLAMP = -PI/10
const NORMAL_HIGH_CLAMP = PI/3
const NORMAL_LOWER_CLAMP = -PI/2.5
const FOCUS_Y_CLAMP = PI/3

@export_range(0.0, 1.0) var mouse_sensitivity := 0.15
@export var flipped_vertical : bool = false:
	set(value):
		flipped_vertical = value
		if value == true:
			vertical_sign = 1
		elif value == false:
			vertical_sign = -1
			
var vertical_sign : int = -1

@export_category("Gameplay Flags")
@export var has_door_key : bool = false
@export var has_hidden_handle : bool = false
@export var has_cabinets_clue : bool = false

func _ready() -> void:
	initial_cam_hold_transform = camera_hold.transform
	high_cam_clamp = PAIN_HIGH_CLAMP
	lower_cam_clamp = PAIN_LOWER_CLAMP

func remove_neck_pain() -> void:
	high_cam_clamp = NORMAL_HIGH_CLAMP
	lower_cam_clamp = NORMAL_LOWER_CLAMP
	has_neck_pain = false
	text_manager.play_voice(TextManager.voices.RELIEF)

func _unhandled_input(event: InputEvent) -> void:
	if not MenuManager.is_in_game:
		return
		
	if event is InputEventMouseMotion:
		_move_camera_mouse(event)
	
	if is_in_sled and event.is_action_pressed("interact"):
		var new_gift: Gift = GIFTS.pick_random().instantiate()
		world.add_child(new_gift)
		new_gift.global_position = \
			camera.project_position(get_viewport().get_visible_rect().size/2,1.0)
		
		var shoot_dir : Vector3 = camera.global_basis.z
		new_gift.launch(shoot_dir)
		woosh_sound.play()

func _physics_process(delta: float) -> void:
	if not MenuManager.is_in_game:
		return
		
	_move_player(delta)
	_control_camera(delta)
	
	if InputManager.input_mode != InputManager.inputMode.MOUSE:
		_move_camera_joystick()


func disable_movement() -> void:
	move_enabled = false

func enable_movement() -> void:
	move_enabled = true

func zoom_camera(object: Node3D, zoomed_position: Vector3) -> void:
	disable_movement()
	var tween = create_tween()
	tween.tween_property(camera_hold,"global_position",zoomed_position,0.3)
	await tween.finished
	camera_hold.look_at(object.global_position)
	camera.rotation = Vector3.ZERO
	is_camera_focus = true

func reset_camera() -> void:
	var tween = create_tween()
	tween.tween_property(camera_hold,"transform",initial_cam_hold_transform,0.3)
	enable_movement()
	is_camera_focus = false

func _move_player(delta:float) -> void:
	if not move_enabled:
		return
		
	var raw_input: Vector2 = Input.get_vector("left","right","forward","back")
	var forward : Vector3 = camera.global_basis.z
	var right : Vector3 = camera.global_basis.x
	var move_direction : Vector3 = forward * raw_input.y + right * raw_input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()
	velocity = velocity.move_toward(move_direction * move_speed, acceleration * delta)
	move_and_slide()

func _move_camera_mouse(event:InputEvent) -> void:
	if not move_camera_enabled:
		return
		
	if InputManager.input_mode != InputManager.inputMode.MOUSE:
		return
		
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		return
		
	var mouse_event = event as InputEventMouseMotion
	_camera_input_direction = mouse_event.screen_relative * mouse_sensitivity

func _move_camera_joystick() -> void:
	if not move_camera_enabled:
		return
		
	_camera_input_direction = \
		Input.get_vector("look_left","look_right","look_up","look_down")
		
func _control_camera(delta: float) -> void:
	camera.rotation.x += (vertical_sign)*_camera_input_direction.y * delta
	if camera.rotation.x < 1.1*lower_cam_clamp and has_neck_pain:
		pain_anim.play("pain")
		
	camera.rotation.x = clamp(camera.rotation.x, lower_cam_clamp, high_cam_clamp)
	camera.rotation.y -= _camera_input_direction.x * delta
	if is_camera_focus:
		camera.rotation.y = clamp(camera.rotation.y,-FOCUS_Y_CLAMP,FOCUS_Y_CLAMP)
	
	_camera_input_direction = Vector2.ZERO
