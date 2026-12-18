extends Button

signal scene_change_requested(next: PackedScene)

@export var scene: PackedScene

func _on_button_up() -> void:
	scene_change_requested.emit(scene)
