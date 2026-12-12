class_name InteractableMesh extends MeshInstance3D

const HIGHLIGHT_BIG = preload("uid://cc3vu1oms64fb")
const HIGHLIGHT_SMALL = preload("uid://criacaij8mu1g")

@export var highlight_size : meshSize

enum meshSize {BIG,SMALL}


func show_highlight() -> void:
	if highlight_size == meshSize.BIG:
		material_overlay = HIGHLIGHT_BIG
	elif highlight_size == meshSize.SMALL:
		material_overlay = HIGHLIGHT_SMALL

func hide_highlight() -> void:
	material_overlay = null
