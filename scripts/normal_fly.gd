extends CharacterBody2D

var HP = 10
const SPEED = 200
var is_chasing = false
var playing = true
	

func _physics_process(delta: float) -> void:
	if not is_chasing:
		return
	
	if playing:
		if randf() > 0.7:
			$AudioStreamPlayer.play()
			playing = false
	
	if HP <= 0:
		self.queue_free()
	
	var player_dir = Global.player.position - self.position
	self.velocity = player_dir.normalized() * SPEED
	move_and_slide()


func get_attacked(damage: int):
	HP -= damage


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	pass # Replace with function body.


func _on_audio_stream_player_finished() -> void:
	playing = true
	pass # Replace with function body.
