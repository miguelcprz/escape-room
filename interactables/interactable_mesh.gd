class_name InteractableMesh extends MeshInstance3D
const HIGHLIGHT = preload("uid://cc3vu1oms64fb")


func show_highlight() -> void:
	material_overlay = HIGHLIGHT

func hide_highlight() -> void:
	material_overlay = null
