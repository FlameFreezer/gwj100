class_name SceneManager extends Node

var current_scene_root: SceneRoot
var current_scene: PackedScene

func change_to_scene(next: PackedScene) -> void:
	current_scene = next
	_load_current_scene()

func reload_current_scene() -> void:
	_load_current_scene()

func _load_current_scene() -> void:
	if current_scene_root:
		current_scene_root.queue_free()
		await current_scene_root.tree_exited
	current_scene_root = current_scene.instantiate()
	current_scene_root.requested_scene_change.connect(change_to_scene)
	current_scene_root.requested_scene_reload.connect(reload_current_scene)
	add_child(current_scene_root)
