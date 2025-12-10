extends CharacterBody2D

var HP = 15
const SPEED = 200
var state
var is_chasing = false
var shoot_cooldown = 1.5
var shoot_timer = 0.0
var shootable = true
var player_dir

@export var blood_tear: Resource

func _physics_process(delta: float) -> void:
	shoot_timer -= delta
	if shoot_timer <= 0:
		shoot_timer = shoot_cooldown
		shootable = true
	else:
		shootable = false
	
	if not is_chasing:
		return
	
	if HP <= 0:
		self.queue_free()
	
	player_dir = Global.player.position - self.position
	if player_dir.length() > 350:
		state = "chase"
	else:
		state  = "shoot"
	
	if state == "chase":
		self.velocity = player_dir.normalized() * SPEED
	else:
		self.velocity = Vector2(0, 0)
		if shootable:
			$AnimatedSprite2D.play("attack")
			$Timer.start()
	move_and_slide()


func get_attacked(damage: int):
	HP -= damage


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	pass # Replace with function body.


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "attack":
		$AnimatedSprite2D.play("default")
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	var instantiated_blood_tear = blood_tear.instantiate()
	get_node("/root").add_child(instantiated_blood_tear)
			
	instantiated_blood_tear.dir(player_dir.normalized())
	instantiated_blood_tear.position = self.position + Vector2(0, 40)
	pass # Replace with function body.
