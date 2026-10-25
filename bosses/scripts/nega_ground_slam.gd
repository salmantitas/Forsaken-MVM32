class_name ESNegaGroundSlam
extends EnemyState

@export var cooldown : float = 5
@export var tween_pos_1 : Vector2 = Vector2(500, 300)
@export var tween_pos_2 : Vector2 = Vector2(500, 475)
var on_cooldown : bool = false

func enter() -> void:
	blackboard.can_decide = false
	on_cooldown = true
	enemy.velocity = Vector2.ZERO
	enemy.animation.play("ground_slam")
	enemy.affected_by_gravity = false
	
	var tween : Tween = create_tween()
	tween.set_ease(tween.EASE_IN_OUT)
	tween.tween_property(enemy, "global_position", tween_pos_1, 1)
	
	tween.tween_interval(1.2)
	
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(enemy, "global_position", tween_pos_2, 0.25)
	
	tween.tween_interval(0.2)
	
	tween.tween_callback(_on_tween_finished)

func re_enter() -> void:
	pass

func exit() -> void:
	blackboard.can_decide = true
	enemy.affected_by_gravity = true

func physics_update( _delta : float ) -> void:
	pass

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false

func can_use() -> bool:
	return not on_cooldown

func _on_tween_finished() -> void:
	run_cooldown()
	blackboard.can_decide = true
	enemy.affected_by_gravity = true
	
