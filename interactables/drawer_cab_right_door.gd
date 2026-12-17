extends MeshInstance3D

@export var left_door : DrawerCabBody
@export var top_left_drawer : DrawerCabBody
@export var bottom_left_drawer : DrawerCabBody
@export var top_right_drawer : DrawerCabBody
@export var bottom_right_drawer : DrawerCabBody
@onready var pill_coll: CollisionShape3D = $"../../PillsContainer/Pill/PillColl"

@export var flyer_left_door : InteractableBody
@export var flyer_right_door : InteractableBody

@onready var drawer_cab_right_door_anim: AnimationPlayer = $DrawerCabRightDoorAnim
@onready var open_drawer_cab_right_door: AudioStreamPlayer3D = $OpenDrawerCabRightDoor

@export var player : Player

var has_opened : bool = false

func _ready() -> void:
	left_door.is_open_changed.connect(check_solution)
	top_left_drawer.is_open_changed.connect(check_solution)
	bottom_left_drawer.is_open_changed.connect(check_solution)
	top_right_drawer.is_open_changed.connect(check_solution)
	bottom_right_drawer.is_open_changed.connect(check_solution)
	flyer_left_door.is_open_changed.connect(check_solution)
	flyer_right_door.is_open_changed.connect(check_solution)
	
func check_solution() -> void:
	if has_opened:
		return
		
	if left_door.is_open and\
	top_left_drawer.is_open and\
	not bottom_left_drawer.is_open and\
	not top_right_drawer.is_open and\
	bottom_right_drawer.is_open and\
	flyer_left_door.is_open and\
	not flyer_right_door.is_open:
		has_opened = true
		open_drawer_cab_right_door.play()
		drawer_cab_right_door_anim.play("open")
		pill_coll.disabled = false
		player.has_cabinets_clue = false
		
		
