extends Area2D

var HP = 15

func _ready() -> void:
	$Node2D/wood.play("default")
	$Node2D/fire.play("default")
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if HP <= 10 and HP > 5:
		$Node2D/fire.scale.x = 0.8
		$Node2D/fire.scale.y = 0.8
		$Node2D/fire.position.y = 4
	elif HP <=5 and HP > 0:
		$Node2D/fire.scale.x = 0.6
		$Node2D/fire.scale.y = 0.6
		$Node2D/fire.position.y = 7
	elif HP <= 0:
		$CollisionShape2D.disabled = true
		$Node2D/fire.hide()
		$Node2D/wood.play("no_fire")
	pass


func get_attacked(damage: int):
	HP -= damage


func _on_body_entered(body: Node) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	elif body.name == "tear":
		get_attacked(body.damage)
		body.play_explode()
	pass # Replace with function body.
