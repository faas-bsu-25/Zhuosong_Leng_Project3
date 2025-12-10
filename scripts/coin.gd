extends Area2D

var value

func _ready() -> void:
	$drop.play()
	$CollisionShape2D.set_deferred("disabled", true)
	$AnimationPlayer.play("spawn")
	if self.is_in_group("penny"):
		value = 1
	elif self.is_in_group("dime"):
		value = 10
	elif self.is_in_group("nickel"):
		value = 5
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "spawn":
		$AnimationPlayer.play("shining")
		$CollisionShape2D.disabled = false
	if anim_name == "pick":
		self.queue_free()
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		$pick_up.play()
		Global.collect_coin(value)
		$AnimationPlayer.play("pick")
	pass # Replace with function body.
