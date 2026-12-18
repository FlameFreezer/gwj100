class_name SceneManager extends Node

var current_scene_root: SceneRoot

func change_to_scene(next: PackedScene) -> void:
	if current_scene_root:
		current_scene_root.queue_free()
	current_scene_root = next.instantiate()
	current_scene_root.requested_scene_change.connect(change_to_scene)
	add_child(current_scene_root)
