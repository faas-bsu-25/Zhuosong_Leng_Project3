extends RigidBody2D

var HP
var soul_HP
var price

func _ready() -> void:
	$CollisionShape2D.disabled = true
	$AnimationPlayer.play("spawn")
	if self.is_in_group("full_heart"):
		HP = 1
	elif self.is_in_group("half_heart"):
		HP = 0.5
	elif self.is_in_group("full_soul_heart"):
		soul_HP = 1
	elif self.is_in_group("half_soul_heart"):
		soul_HP = 0.5
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node) -> void:
	if body.name == "player" or body.name == "re_born_player":
		if price:
			if Global.coins_collected >= price:
				Global.consume_coin(price)
				heal(body)
		else:
			heal(body)
	pass # Replace with function body.


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "spawn":
		$AnimationPlayer.play("pulsing")
		$CollisionShape2D.disabled = false
	if anim_name == "pick":
		self.queue_free()
	pass # Replace with function body.

func heal(body):
	if HP:
		if body.HP == 3:
			return
		elif body.HP == 2.5:
			body.HP += 0.5
		elif body.HP <= 2:
			body.HP += HP
	elif soul_HP:
		if body.soul_HP == 5:
			return
		elif body.soul_HP == 4.5:
			body.soul_HP += 0.5
		elif body.soul_HP <= 4:
			body.soul_HP += soul_HP
	$AnimationPlayer.play("pick")
	$rehealth.play()

func set_price(p):
	price = p
