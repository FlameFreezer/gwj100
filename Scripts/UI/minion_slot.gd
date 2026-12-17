class_name MinionSlot extends Control

func _ready() -> void:
	focus_mode = Control.FOCUS_ALL
	focus_entered.connect(_on_focus_entered)
	focus_exited.connect(_on_focus_exited)

func _on_focus_entered() -> void:
	print("Focus!")
	
func _on_focus_exited() -> void:
	print("Exit")
