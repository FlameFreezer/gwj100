extends Control

@export var resource: NamedResource

@onready var hover_desc: StringName = resource.description
@onready var hover_name: StringName = resource.name

func _ready() -> void:
	mouse_entered.connect(_activate_hover_tooltip)
	mouse_exited.connect(_deactivate_hover_tooltip)
	focus_mode = Control.FOCUS_ALL
	mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_ENABLED

func _process(_delta: float) -> void:
	pass

func _activate_hover_tooltip() -> void:
	grab_focus()
	print(hover_name)

func _deactivate_hover_tooltip() -> void:
	if has_focus():
		release_focus()
	print("Hover leave!")
