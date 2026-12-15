extends Control

@export var money_display: Label
@export var ability_progress_bars: Array[ProgressBar]
@export var minion_progress_bars: Array[ProgressBar]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func update_money_display(money: int) -> void:
	money_display.text = "Money: %d" % money

func update_ability_progress_bar(ability_index: int, value: float) -> void:
	if ability_index == 0:
		return
	ability_progress_bars[ability_index].value = 1.0 - value

func update_minion_progress_bar(minion_index: int, value: float) -> void:
	minion_progress_bars[minion_index].value = value
