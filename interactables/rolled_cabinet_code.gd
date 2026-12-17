extends InteractableBody
@onready var cabinet_code: MeshInstance3D = $"../../Cube_045/CabinetCode"
@onready var paper_sound: AudioStreamPlayer3D = $"../PaperSound"
@export var drawer_cab_right_door : MeshInstance3D

func interact() -> void:
	cabinet_code.show()
	paper_sound.play()
	if not drawer_cab_right_door.has_opened:
		player.has_cabinets_clue = true
	player.text_manager.play_voice(TextManager.voices.SEEN_IT)
	queue_free()
