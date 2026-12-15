extends InteractableBody
@onready var cabinet_code: MeshInstance3D = $"../../Cube_045/CabinetCode"
@onready var paper_sound: AudioStreamPlayer3D = $"../PaperSound"


func interact() -> void:
	cabinet_code.show()
	paper_sound.play()
	player.text_manager.play_voice(TextManager.voices.SEEN_IT)
	queue_free()
