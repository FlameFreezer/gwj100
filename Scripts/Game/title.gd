extends Control

@export var level_one: PackedScene

func _on_level_one_button_down() -> void:
	get_tree().change_scene_to_packed(level_one)
