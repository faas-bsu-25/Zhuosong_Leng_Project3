extends CharacterBody2D

var HP = 20
var snd_HP = 15.0
const SPEED = 180
var state = "chase"
var is_chasing = false
var played_restore_anim = false
var player_dir
var restore_cooldown = 1.5
var restore_timer = 0
var playing = true
var dead = false

func _physics_process(delta: float) -> void:
	if not is_chasing:
		return
	
	if playing:
		if randf() > 0.8:
			$AudioStreamPlayer.play()
			playing = false
	
	if HP <= 0 and not dead:
		dead = true
		$dead_burst2.play()
		state = "restore"
	if snd_HP <= 0:
		self.queue_free()
	
	player_dir = Global.player.position - self.position
	
	if state == "chase":
		$body.show()
		$head.show()
		$restore.hide()
		
		$Area2D.monitoring = true
		$normal_collision.disabled = false
		$restore_collision.disabled = true
		self.collision_layer = 4
		self.collision_mask = 4
		
		$body.play("walk_left_right")
		self.velocity = player_dir.normalized() * SPEED
		if self.velocity.x <= 0:
			$body.flip_h = true
		else:
			$body.flip_h = false
	else:
		self.velocity = Vector2(0, 0)
		$body.hide()
		$head.hide()
		$restore.show()
		
		$Area2D.monitoring = false
		$normal_collision.disabled = true
		$restore_collision.disabled = false
		self.collision_layer = 8
		self.collision_mask = 8
		
		if snd_HP >= 35 and not played_restore_anim:
			played_restore_anim = true
			$restore.play("restore")
		elif snd_HP < 35:
			$restore.play("stage1")
		
		restore_timer -= delta
		if restore_timer <= 0 and snd_HP < 35:
			snd_HP += 5
			restore_timer = restore_cooldown
			print(snd_HP)
		
		
	move_and_slide()


func get_attacked(damage: int):
	if HP > 0:
		HP -= damage
	elif HP <= 0:
		snd_HP -= damage


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	pass # Replace with function body.


func _on_restore_animation_finished() -> void:
	if $restore.animation == "restore":
		print("!")
		played_restore_anim = false
		state = "chase"
		HP = 20
		snd_HP = 15
	pass # Replace with function body.


func _on_audio_stream_player_finished() -> void:
	playing = true
	pass # Replace with function body.
