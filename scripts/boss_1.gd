extends CharacterBody2D

var HP = 200
const SPEED = 200
const JUMP_ATTACK_SPEED = 250

var state = "chase"
var attacking = true
var state_entered = false
var is_chasing = false

var player_dir
var chance

@export var blood_tear: Resource
@onready var hp_bar = $ProgressBar

func _ready() -> void:
	hp_bar.visible = false


func _physics_process(delta):
	if not is_chasing:
		return
	
	if HP < hp_bar.max_value:
		hp_bar.visible = true
	
	if HP <= 0:
		queue_free()
	
	# Update player directory
	player_dir = Global.player.position - position
	
	
	if attacking:
		attacking = false
		choose_state()
	
	
	if not state_entered:
		state_entered = true
		enter_state(state)
	
	
	move_and_slide()


func choose_state():
	if player_dir.length() > 350:
		chance = randf()
		if chance > 0.8:
			state = "shoot_attack"
		elif chance > 0.6:
			state = "jump_attack"
		else:
			state = "chase"
	else:
		chance = randf()
		if chance > 0.5:
			state = "chase"
		else:
			state = "shoot_attack"

	state_entered = false


func enter_state(s):
	match s:

		"jump_attack":
			velocity = Vector2.ZERO
			$AnimationPlayer.play("jump_attack")
			$jump_speed_latency.start()
			$jump_speed_timer.start()

		"shoot_attack":
			velocity = Vector2.ZERO
			$AnimationPlayer.play("shoot_attack")
			$shooting_timer.start()

		"chase":
			velocity = Vector2.ZERO
			if $chase_timer.is_stopped():
				$chase_timer.start()


func _on_area_2d_body_entered(body):
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()


func get_attacked(damage: int):
	HP -= damage
	hp_bar.value = HP
	hp_bar.create_tween().tween_property(hp_bar, "modulate", Color.WHITE, 0.2)
	if HP <= 0:
		queue_free()

func shooting():
	var base_dir = player_dir.normalized()
	shoot_cone(base_dir)


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "jump_attack" or anim_name == "shoot_attack":
		attacking = true
		state_entered = false


func _on_chase_timer_timeout():
	if state != "chase":
		return

	var dir = (Global.player.position - position).normalized()
	velocity = dir * 300

	await get_tree().create_timer(0.1).timeout
	velocity = Vector2.ZERO

	attacking = true
	state_entered = false


func _on_jump_speed_latency_timeout():
	velocity = player_dir.normalized() * JUMP_ATTACK_SPEED


func _on_jump_speed_timer_timeout():
	velocity = Vector2.ZERO
	state_entered = false


func _on_shooting_timer_timeout():
	shooting()


func shoot_cone(center_dir):
	var angles = [-30, -10, 10, 30]
	
	for a in angles:
		var b = blood_tear.instantiate()
		get_tree().root.add_child(b)
		
		var dir = center_dir.rotated(deg_to_rad(a))
		b.dir(dir)
		b.position = position
