extends Area2D

var num
var price

func _ready() -> void:
	$CollisionShape2D.disabled = true
	$AnimationPlayer.play("spawn")
	
	if self.is_in_group("single_bomb"):
		num = 1
	elif self.is_in_group("double_bombs"):
		num = 2


func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "spawn":
		$CollisionShape2D.disabled = false

	elif anim_name == "pick":
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		if price:
			if Global.coins_collected >= price:
				Global.collect_bomb(num)
				Global.consume_coin(price)
				$AnimationPlayer.play("pick")
				$pick.play()
		else:
			Global.collect_bomb(num)
			$AnimationPlayer.play("pick")
			$pick.play()


func set_price(p):
	price = p
