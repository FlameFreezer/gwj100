class_name MinionSlot extends Control

signal minion_selected(type: Minion.Type)

@export var minion_type: Minion.Type
@export var initial_focus: bool = false
var highlight: ColorRect = null

func _ready() -> void:
	focus_mode = Control.FOCUS_ALL
	focus_entered.connect(_on_focus_entered)
	focus_exited.connect(_on_focus_exited)
	
	# Create highlight effect
	highlight = ColorRect.new()
	highlight.color = Color(1, 0, 0, 0.14)
	highlight.set_anchors_preset(Control.PRESET_FULL_RECT)
	highlight.visible = false
	highlight.mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_DISABLED
	add_child(highlight)
	
	if initial_focus:
		grab_focus()

func _on_focus_entered() -> void:
	minion_selected.emit(minion_type)
	highlight.visible = true
	
func _on_focus_exited() -> void:
	highlight.visible = false
	

static func _push_input_event(action_name: StringName) -> void:
	var action := InputEventAction.new()
	action.action = action_name
	action.pressed = true
	Input.parse_input_event(action)

func _input(event: InputEvent) -> void:
	if not has_focus():
		return
	if event is InputEventMouseButton and event.is_pressed():
		var ev := event as InputEventMouseButton
		if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_push_input_event("ui_focus_next")
		elif ev.button_index == MOUSE_BUTTON_WHEEL_UP:
			_push_input_event("ui_focus_prev")
