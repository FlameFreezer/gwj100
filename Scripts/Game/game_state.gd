extends Node

var title_scene: PackedScene = preload("res://Scenes/Menu/title.tscn")
@onready var scene_manager: SceneManager = $SceneManager

func _ready() -> void:
	scene_manager.change_to_scene(title_scene)
