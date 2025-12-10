extends CharacterBody2D

var HP = 20
const SPEED = 180
var state = "idle"
var is_chasing = false
var awaked = false
var player_dir
var sounds = [preload("res://sounds/Shakey_Kid_Roar_0.mp3"),
			preload("res://sounds/Shakey_Kid_Roar_1.mp3"),
			preload("res://sounds/Shakey_Kid_Roar_2.mp3")]

func _physics_process(delta: float) -> void:
	if not is_chasing:
		return
	
	if HP <= 0:
		self.queue_free()
	
	player_dir = Global.player.position - self.position
	if player_dir.length() < 150:
		$wake_up.stream = sounds.pick_random()
		$wake_up.play()
		
		state = "chase"
		if not awaked:
			$head.play("wake_up")
			awaked = true
	
	if state == "chase":
		$body.play("left_right")
		self.velocity = player_dir.normalized() * SPEED
		if self.velocity.x <= 0:
			$body.flip_h = true
		else:
			$body.flip_h = false
	else:
		$body.play("idle")
		$head.play("idle")
	move_and_slide()


func get_attacked(damage: int):
	HP -= damage


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	pass # Replace with function body.


func _on_head_animation_finished() -> void:
	if $head.animation == "wake_up":
		$head.play("chase")
	pass # Replace with function body.
