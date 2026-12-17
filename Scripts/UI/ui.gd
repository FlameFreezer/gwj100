extends Control

signal restart_requested
signal minion_selected(type: Minion.Type)

@onready var main_hud: MainHud = $MainHud

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func update_money_display(money: int) -> void:
	main_hud.money_display.text = "%d" % money

func update_ability_progress_bar(ability_index: int, value: float) -> void:
	if ability_index == 0:
		return
	main_hud.ability_progress_bars[ability_index].value = 1.0 - value

func update_minion_progress_bar(minion_index: int, value: float) -> void:
	main_hud.minion_progress_bars[minion_index].value = value

func _on_game_state_game_win() -> void:
	$"Game End/Label".text = "You Win!"
	$"Game End".visible = true

func _on_game_state_game_loss() -> void:
	$"Game End/Label".text = "Game Over!"
	$"Game End".visible = true

func _on_restart_button_up() -> void:
	restart_requested.emit()

func _on_spawner_minion_recharge_timer_changed(type: Minion.Type, value: float) -> void:
	main_hud.minion_progress_bars[type].value = value


func _on_player_selected_minion_changed(minion: Minion.Type) -> void:
	pass
	#for type: Minion.Type in main_hud.minion_selection_highlights:
	#	if type == minion:
	#		main_hud.minion_selection_highlights[type].visible = true
	#	else:
	#		main_hud.minion_selection_highlights[type].visible = false

func _on_minion_selected(type: Minion.Type) -> void:
	minion_selected.emit(type)
