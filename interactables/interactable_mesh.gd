class_name InteractableMesh extends MeshInstance3D
var highlight = preload("uid://cc3vu1oms64fb")


func show_highlight() -> void:
	material_overlay = highlight

func hide_highlight() -> void:
	material_overlay = null
