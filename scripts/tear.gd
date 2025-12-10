extends RigidBody2D

var damage = 5
var gravity = 8
var is_horizontal_shooting = true
const drag = .99
const speed = 500
const falling_threshold = 450
var sounds = [preload("res://sounds/Tears_Fire_0.mp3"),
			preload("res://sounds/Tears_Fire_1.mp3"),
			preload("res://sounds/Tears_Fire_2.mp3")]

func _ready() -> void:
	$shoot.stream = sounds.pick_random()
	$shoot.play()
	
	$AnimationPlayer.play("shadow")

func dir(atk_dir):
	$AnimatedSprite2D.play("default")
	linear_velocity = atk_dir * speed

func _process(delta: float) -> void:
	linear_velocity *= drag
	
	if is_horizontal_shooting:
		if abs(linear_velocity.x) <= 400:
			play_explode()
			gravity_scale = 0
			return
		
		if gravity_scale != 0:
			gravity_scale *= 1.05
		if gravity_scale == 0 and abs(linear_velocity.x) <= falling_threshold:
			gravity_scale = gravity
		
	else:
		if abs(linear_velocity.y) <= 400:
			play_explode()


func _on_body_entered(body: Node2D) -> void:
	#attack the body if it's able to be attacked
	if body.has_method("get_attacked"):
		body.get_attacked(damage)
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
