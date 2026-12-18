class_name SceneRoot extends Node

signal requested_scene_change(scene: PackedScene)

func _on_scene_change_requested(next: PackedScene) -> void:
	requested_scene_change.emit(next)
