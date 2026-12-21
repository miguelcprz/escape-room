extends MeshInstance3D
@onready var floor_cabinet_anim: AnimationPlayer = $"../FloorCabinetAnim"
@export var player : Player
@export var wheel_protection : WheelProtection
@onready var lock_open_sound: AudioStreamPlayer3D = $LockOpenSound
var is_open : bool = false:
	set(value):
		is_open = value
		if value == true:
			opened.emit()
			
@export var first_wheel : CodeWheel
@export var second_wheel : CodeWheel
@export var third_wheel : CodeWheel
@export var fourth_wheel : CodeWheel

@export var first_num : int
@export var second_num : int
@export var third_num : int
@export var fourth_num : int

signal opened

func _ready() -> void:
	first_wheel.changed_pos.connect(check_combination)
	second_wheel.changed_pos.connect(check_combination)
	third_wheel.changed_pos.connect(check_combination)
	fourth_wheel.changed_pos.connect(check_combination)
	
func check_combination() -> void:
	if first_wheel.current_pos == first_num and\
	second_wheel.current_pos == second_num and\
	third_wheel.current_pos == third_num and\
	fourth_wheel.current_pos == fourth_num:
		floor_cabinet_anim.play("open")
		lock_open_sound.play()
		wheel_protection.is_open = true
		is_open = true
		await get_tree().create_timer(1.0,false).timeout
		player.text_manager.play_voice(TextManager.voices.OLD_PUNK)
