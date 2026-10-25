class_name DecisionEngineNega
extends DecisionEngine

@onready var es_death: ESDeath = %ESDeath
@onready var es_attack: ESAttack = %ESAttack
@onready var es_chase: ESChase = %ESChase
@onready var es_nega_dash: ESNegaDash = %ESNegaDash
@onready var es_nega_jump: ESNegaJump = %ESNegaJump
@onready var es_nega_ground_slam: ESNegaGroundSlam = %ESNegaGroundSlam

@export var idle_state : EnemyState

var regular_attacks : int = 0

func _ready() -> void:
	await super() # Maintains important setup code & timing
	# Implement your scripts here
	pass

func decide() -> EnemyState:
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return es_death
	
	if current_state is ESDeath or not blackboard.can_decide:
		return null
	
	if blackboard.target:
		
		if PlayerHud.boss_hp_bar.value < 0.5:
			if es_nega_ground_slam.can_use():
				return es_nega_ground_slam
			
		if es_nega_dash.can_attack() and regular_attacks > 3:
			regular_attacks = 0
			return es_nega_dash
		if es_attack.can_attack():
			regular_attacks += 1
			return es_attack
		if blackboard.distance_to_target >= es_attack.attack_range:
			return es_chase
		elif es_nega_jump.can_jump():
			return es_nega_jump
	
	return idle_state # default state
