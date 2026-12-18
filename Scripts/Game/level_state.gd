extends Node

signal game_over(won_level: bool, leftover_money: int)

var goals: Array[Node]
var minions: Dictionary[Minion, Object]
var player_money: int

func _ready() -> void:
	goals = get_tree().get_nodes_in_group("Goals")
	game_over.connect(GameState.add_saved_money)

func _process(_delta: float) -> void:
	for goal: Goal in goals:
		# If any goal is alive, the level cannot be won, so we check loss state
		if goal.hittable.health > 0.0:
			var loss_state: bool = check_loss_state()
			if loss_state:
				game_over.emit(false)
				set_process(false)
			return
	# At this point, we know all goals are dead, so the level is won
	game_over.emit(true, player_money)
	set_process(false)

func check_loss_state() -> bool:
	return player_money == 0 and minions.size() == 0

func _on_spawner_minion_spawned(minion: Minion) -> void:
	minions.get_or_add(minion)
	minion.on_minion_death.connect(_on_minion_death)

func _on_minion_death(minion: Minion) -> void:
	minions.erase(minion)

func _on_player_money_changed(value: int) -> void:
	player_money = value
