extends Node

signal game_loss
signal game_win

var goals: Array[Node]
var minions: Dictionary
var out_of_money: bool = false

func _ready() -> void:
	goals = get_tree().get_nodes_in_group("Goals")

func _process(_delta: float) -> void:
	for goal: Goal in goals:
		# If any goal is alive, the level cannot be won, so we check loss state
		if goal.hittable.health > 0.0:
			var loss_state: bool = check_loss_state()
			if loss_state:
				print("Game loss!")
				game_loss.emit()
			return
	# At this point, we know all goals are dead, so the level is won
	print("Game win!")
	game_win.emit()

func check_loss_state() -> bool:
	return out_of_money and minions.size() == 0

func _on_spawner_minion_spawned(minion: Minion) -> void:
	minions.get_or_add(minion)
	minion.on_minion_death.connect(_on_minion_death)
	#print(minion.hittable.on_health_reach_zero.is_connected(_on_minion_death))

func _on_minion_death(minion: Minion) -> void:
	print("Minion death")
	minions.erase(minion)

func _on_player_money_changed(value: int) -> void:
	out_of_money = value == 0
