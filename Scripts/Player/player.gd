extends CharacterBody3D

signal money_changed(value: int)
signal ability_time_changed(ability_index: int, value: float)
signal selected_minion_changed(minion: Minion.Type)

## How fast the player moves
@export var speed: float
## With the orthogonal camera, horizontal motion appears faster than vertical motion, so we multiply the horizontal component of velocity by this factor
@export var horizontal_speed_dampening_factor: float
@export var money: int:
	set(value):
		money = value
		money_changed.emit(value)
@export var spawner: Spawner
@export_category("Abilities")
@export var abilities: Dictionary[Abilities, Ability]
@export var fortify_heal_rate: float
@export var fortify_minion_speed_reduction: float
@export var fortify_defense: float
@export var fortify_heal_amount: float
@export var rally_minion_speed_increase: float
@export var fortify_color: Color
@export var rally_color: Color

@onready var ability_range: Area3D = $AbilityRange
@onready var shadow: Sprite3D = $AbilityRange/Shadow
@onready var shadow_base_color: Color = shadow.modulate

enum Abilities {NONE, FORTIFY, RALLY}
var active_ability: Abilities = Abilities.NONE
var minions_in_ability_range: Dictionary
var time_since_fortify_heal: float = 0.0
var time_since_ability_start: float = 0.0:
	set(value):
		time_since_ability_start = value
		if active_ability != Abilities.NONE:
			ability_time_changed.emit(active_ability, time_since_ability_start / abilities[active_ability].duration)
var selected_minion_index: int = 0:
	set(value):
		value %= minion_types.size()
		if value != selected_minion_index:
			selected_minion_changed.emit(minion_types[value])
		selected_minion_index = value
const minion_types: Array[Minion.Type] = [Minion.Type.ROBOT, Minion.Type.CYBORG, Minion.Type.STEEL_SHELL]

func _ready() -> void:
	money_changed.emit(money)
	selected_minion_changed.emit(minion_types[selected_minion_index])
	
func activate_ability(ability: Abilities) -> void:
	ability_range.monitoring = true
	active_ability = ability
	time_since_ability_start = 0.0
	money -= abilities[ability].cost
	match active_ability:
		Abilities.FORTIFY:
			shadow.modulate = fortify_color
		Abilities.RALLY:
			shadow.modulate = rally_color

func deactivate_ability() -> void:
	ability_range.monitoring = false
	active_ability = Abilities.NONE
	shadow.modulate = shadow_base_color

func _input(event: InputEvent) -> void:
	pass
	#if event is InputEventMouseButton and event.is_pressed():
	#	var ev := event as InputEventMouseButton
	#	if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
	#		selected_minion_index += 1
	#	elif ev.button_index == MOUSE_BUTTON_WHEEL_UP:
	#		selected_minion_index -= 1

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	
	if Input.is_action_pressed("spawn_minion") and spawner.minion_recharge_timers[minion_types[selected_minion_index]] == 0.0 and money >= Minion.type_to_data[minion_types[selected_minion_index]].cost:
		spawner.spawn_minion(minion_types[selected_minion_index])
		money -= Minion.type_to_data[minion_types[selected_minion_index]].cost
	if active_ability == Abilities.NONE and Input.is_action_just_pressed("ability_fortify") and money > abilities[Abilities.FORTIFY].cost:
		activate_ability(Abilities.FORTIFY)
		time_since_fortify_heal = 0.0
	if active_ability == Abilities.NONE and Input.is_action_just_pressed("ability_rally") and money > abilities[Abilities.RALLY].cost:
		activate_ability(Abilities.RALLY)
		
	handle_ability(delta)

func handle_ability(delta: float) -> void:
	if active_ability == Abilities.NONE:
		return
	match active_ability:
		Abilities.FORTIFY:
			time_since_fortify_heal += delta
			# Countdown to heal
			if time_since_fortify_heal >= fortify_heal_rate:
				minions_in_ability_range.keys().map(func (minion: Minion):
					minion.hittable.add_health(min(fortify_heal_amount * minion.hittable.base_health, 5))
				)
				time_since_fortify_heal -= fortify_heal_rate
			# Countdown to ability end
	time_since_ability_start += delta
	if time_since_ability_start >= abilities[active_ability].duration:
		deactivate_ability()

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed * abs(cos(input_dir.angle()))
		if input_dir.y == 0.0:
			velocity.x *= horizontal_speed_dampening_factor
		velocity.z = direction.z * speed * abs(sin(input_dir.angle()))
	else:
		velocity.x = 0
		velocity.z = 0
	
	move_and_slide()

func _on_ability_range_body_entered(body: Node3D) -> void:
	minions_in_ability_range.get_or_add(body, null)
	var minion: Minion = body
	match active_ability:
		Abilities.FORTIFY:
			minion.speed = minion.base_speed * fortify_minion_speed_reduction
			minion.hittable.defense += fortify_defense
		Abilities.RALLY:
			minion.speed = minion.base_speed * rally_minion_speed_increase

func _on_ability_range_body_exited(body: Node3D) -> void:
	minions_in_ability_range.erase(body)
	var minion: Minion = body
	match active_ability:
		Abilities.FORTIFY:
			minion.speed = minion.base_speed
			minion.hittable.defense = minion.hittable.base_defense
		Abilities.RALLY:
			minion.speed = minion.base_speed
