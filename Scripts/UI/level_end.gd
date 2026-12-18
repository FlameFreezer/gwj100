class_name LevelEnd extends Control
@onready var display_text: Label = $Label

func _ready() -> void:
	visible = false

func _update_display(won_level: bool, leftover_money: int = 0) -> void:
	if won_level:
		display_text.text = "Rebels Crushed\nRemaining Voda: %d" % leftover_money
	else:
		display_text.text = "Defeat"
	visible = true

func _on_restart_button_down() -> void:
	get_tree().reload_current_scene()
