extends MeshInstance3D
@onready var floor_cabinet_anim: AnimationPlayer = $"../FloorCabinetAnim"

@export var wheel_protection : WheelProtection

@export var first_wheel : CodeWheel
@export var second_wheel : CodeWheel
@export var third_wheel : CodeWheel
@export var fourth_wheel : CodeWheel

@export var first_num : int
@export var second_num : int
@export var third_num : int
@export var fourth_num : int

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
		wheel_protection.is_open = true
