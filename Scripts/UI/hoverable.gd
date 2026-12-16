extends Control

@export var resource: NamedResource

@onready var hover_name: StringName = resource.name
@onready var hover_desc: StringName = resource.description

static var hover_tip_scene: PackedScene = preload("res://Scenes/UI/hover_tip.tscn")
var hover_tip_node: Label = null

func _ready() -> void:
	mouse_entered.connect(_activate_hover_tooltip)
	mouse_exited.connect(_deactivate_hover_tooltip)
	focus_mode = Control.FOCUS_ALL
	mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_ENABLED

func _process(_delta: float) -> void:
	pass
	
func _gui_input(event: InputEvent) -> void:
	if not has_focus():
		return
	if event is InputEventMouseMotion:
		var ev := event as InputEventMouseMotion
		hover_tip_node.global_position = ev.global_position

func _activate_hover_tooltip() -> void:
	grab_focus()
	hover_tip_node = hover_tip_scene.instantiate()
	hover_tip_node.text = "%s\n\n%s" % [hover_name, hover_desc]
	add_child(hover_tip_node)

func _deactivate_hover_tooltip() -> void:
	if has_focus():
		release_focus()
	if hover_tip_node:
		hover_tip_node.queue_free()
		hover_tip_node = null
