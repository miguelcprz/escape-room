class_name Sled extends InteractableBody
@onready var sled_cam_look_at: Marker3D = $SledCamLookAt
@onready var sled_cam_pos: Marker3D = $SledCamPos
@onready var coll_1: CollisionShape3D = $CollisionShape3D2
@onready var coll_2: CollisionShape3D = $CollisionShape3D
@onready var jingle_bells: AudioStreamPlayer3D = $Radio/JingleBells

signal is_in_sky
var has_risen : bool = false
var can_move : bool = false

func interact() -> void:
	if has_risen:
		return
	
	has_risen = true
	player.is_in_sled = true
	coll_2.disabled = true
	player.reparent(self)
	player.zoom_camera(sled_cam_look_at,sled_cam_pos.global_position)
	await get_tree().create_timer(0.8).timeout
	var final_height_pos : Vector3 = global_position + Vector3(0,15,0)
	var tween = create_tween()
	tween.tween_property(self,"global_position",final_height_pos,6.0)
	await tween.finished
	is_in_sky.emit()
	jingle_bells.play()
	player.is_in_sled = true
	can_move = true

func _physics_process(_delta: float) -> void:
	if can_move == true:
		move_and_collide(Vector3(0,0,-0.2))

	
	
	
	
	
	
	
	
