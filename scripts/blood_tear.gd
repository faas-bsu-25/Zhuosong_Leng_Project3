extends RigidBody2D

var damage = 5
const drag = .99
const speed = 600
const falling_threshold = 450

func _ready() -> void:
	$blood_shoot.play()
	$AnimationPlayer.play("shadow")

func dir(atk_dir):
	$AnimatedSprite2D.play("default")
	linear_velocity = atk_dir * speed

func _process(delta: float) -> void:
	if linear_velocity.length() <= 10:
		play_explode()
	linear_velocity *= drag


func _on_body_entered(body: Node2D) -> void:
	#attack the body if it's able to be attacked
	if body.name == "player" or body.name == "re_born_player":
		body.hurt()
	play_explode()
	pass # Replace with function body.


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "explode":
		self.queue_free()
	pass # Replace with function body.


func play_explode():
	$AnimatedSprite2D.play("explode")
	linear_velocity = Vector2(0, 0)
	$CollisionShape2D.set_deferred("disabled", true)
	$Sprite2D.hide()
