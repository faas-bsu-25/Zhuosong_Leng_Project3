extends Node2D

const damage = 100

func _ready() -> void:
	self.z_index = 1
	$Area2D/explode_sprite.hide()
	$Area2D/CollisionShape2D.disabled = true
	$AnimationPlayer.play("bomb_placed")
	pass # Replace with function body.


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "bomb_placed":
		$explosion.play()
		$Area2D/bomb_sprite.hide()
		$Area2D/explode_sprite.show()
		$AnimationPlayer.play("explode")
	if anim_name == "explode":
		self.queue_free()
	pass # Replace with function body.


func _on_rigid_body_2d_body_entered(body: Node) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	elif body.has_method("get_attacked"):
		body.get_attacked(damage)
	elif body.has_method("get_bomb_attacked"):
		body.get_bomb_attacked(damage)
	pass # Replace with function body.


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "fireplace":
		area.get_attacked(damage)
	pass # Replace with function body.
