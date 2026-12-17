class_name Hoverable extends Control

@export var resource: NamedResource

static var hover_tip_scene: PackedScene = preload("res://Scenes/UI/hover_tip.tscn")
var hover_tip_node: Label = null

func _ready() -> void:
	mouse_entered.connect(_activate_hover_tooltip)
	mouse_exited.connect(_deactivate_hover_tooltip)
	mouse_filter = Control.MOUSE_FILTER_PASS
	mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_ENABLED

func _process(_delta: float) -> void:
	pass
	
func _gui_input(event: InputEvent) -> void:
	if hover_tip_node == null:
		return
	if event is InputEventMouseMotion:
		var ev := event as InputEventMouseMotion
		hover_tip_node.global_position = ev.global_position + Vector2(12, 12)

func _activate_hover_tooltip() -> void:
	hover_tip_node = hover_tip_scene.instantiate()
	hover_tip_node.text = resource.generate_description()
	add_child(hover_tip_node)

func _deactivate_hover_tooltip() -> void:
	if hover_tip_node:
		hover_tip_node.queue_free()
		hover_tip_node = null
