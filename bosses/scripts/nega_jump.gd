class_name ESNegaJump
extends EnemyState

@export var jump_strength : float = 300
@export var move_speed : float = 200
@export var cooldown : float = 5

var dir : float = 1.0
var on_cooldown : bool = false

func enter() -> void:
	dir = 1
	if enemy.sprite.flip_h == true:
		dir = -1	
	enemy.velocity.y = -jump_strength
	
	blackboard.can_decide = false
	on_cooldown = true
	
	enemy.animation.play("jump")
	enemy.animation.pause()
	
func exit() -> void:
	blackboard.can_decide = true
	run_cooldown()

func physics_update( _delta : float ) -> void:
	enemy.velocity.x = dir * move_speed
	
	if enemy.is_on_floor() and enemy.velocity.y > 0:
		blackboard.can_decide = true
		
	set_jump_frame()

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false

func can_jump() -> bool:
	if not on_cooldown:
		return true
	return false

func set_jump_frame() -> void:
	var frame : float = remap(enemy.velocity.y, jump_strength, 0.0, 0.0, 1)
	enemy.animation.seek(frame, true)
