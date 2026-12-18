class_name SceneRoot extends Node

signal requested_scene_change(scene: PackedScene)
signal requested_scene_reload

func _on_scene_change_requested(next: PackedScene) -> void:
	requested_scene_change.emit(next)

func _on_scene_reload_requested() -> void:
	requested_scene_reload.emit()
