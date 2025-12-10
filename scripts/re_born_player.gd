extends CharacterBody2D


var soul_HP = 3
const SPEED = 19990
var shoot_cooldown = 0.4
var shoot_timer = 0.0
var shootable = true
var left_shooting = true
var right_shooting = false
var movable = true
var sounds = [preload("res://sounds/Isaac_Hurt_Grunt0.mp3"), 
			preload("res://sounds/Isaac_Hurt_Grunt1.mp3"), 
			preload("res://sounds/Isaac_Hurt_Grunt2.mp3")]


@onready var body_ani = $body
@onready var head_ani = $head
@onready var whole_ani = $whole_body

@export var tears: Resource
@export var bomb: Resource


func _ready() -> void:
	Global.player = self
	self.z_index = 1
	
	$rebirth.play()
	whole_ani.hide()
	body_ani.play("idle")
	head_ani.play("face_idle")


func _physics_process(delta: float) -> void:
	get_node("/root/Level_1/UI").update_hearts(null, soul_HP)
	
	if not movable:
		return
	
	if soul_HP == 0:
		$dead.play()
		body_ani.hide()
		head_ani.hide()
		whole_ani.show()
		movable = false
		whole_ani.play("dead")
	
	#Handle bomb placing
	if Input.is_action_just_pressed("place_bomb"):
		var instantiated_bomb = bomb.instantiate()
		get_node("/root").add_child(instantiated_bomb)
		instantiated_bomb.position = self.position + Vector2(-5, 35)
	
	#Handle shooting cooldown
	cooldown_reset()
	shoot_timer -= delta
	if shoot_timer <= 0:
		shoot_timer = shoot_cooldown
		shootable = true
		if left_shooting:
			right_shooting = true
			left_shooting = false
		else:
			right_shooting = false
			left_shooting = true
	else:
		shootable = false
	
	#Get moving and shooting direction
	var atk_dir = Input.get_vector("attack_left", "attack_right", "attack_up", "attack_down")
	var direction = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down")
	
	#Handle shooting animation and bullets' spawn position
	if atk_dir:
		var instantiated_tears = tears.instantiate()
		
		if shootable:
			instantiated_tears.dir(atk_dir)
			get_node("/root").add_child(instantiated_tears)
		
		if atk_dir.x > 0:
			instantiated_tears.is_horizontal_shooting = true
			head_ani.flip_h = false
			head_ani.play("right_attack")
			
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(50, 7)
			else:
				instantiated_tears.position = self.position + Vector2(50, -7)
		elif atk_dir.x < 0:
			instantiated_tears.is_horizontal_shooting = true
			head_ani.flip_h = true
			head_ani.play("right_attack")
			
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(-50, -7)
			else:
				instantiated_tears.position = self.position + Vector2(-50, 7)
		elif atk_dir.y > 0:
			instantiated_tears.is_horizontal_shooting = false
			head_ani.play("downward_attack")
			
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(-7, 30)
			else:
				instantiated_tears.position = self.position + Vector2(7, 30)
		elif atk_dir.y < 0:
			instantiated_tears.is_horizontal_shooting = false
			head_ani.play("upward_attack")
			
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(7, -40)
			else:
				instantiated_tears.position = self.position + Vector2(-7, -40)
	else:
		if direction:
			if direction.x > 0:
				head_ani.flip_h = false
				head_ani.play("face_right")
			elif direction.x < 0:
				head_ani.flip_h = true
				head_ani.play("face_right")
			elif direction.y > 0:
				head_ani.play("face_idle")
			elif direction.y < 0:
				head_ani.play("face_up")
		else:
			head_ani.play("face_idle")
	
	#Handle moving and moving animation
	if direction:
		velocity.x = direction.x * SPEED * delta
		velocity.y = direction.y * SPEED * delta
		
		if direction.x > 0:
			body_ani.flip_h = false
			body_ani.play("walk_right")
		elif direction.x < 0:
			body_ani.flip_h = true
			body_ani.play("walk_right")
		elif direction.x == 0:
			body_ani.play("walk_up_down")
	else:
		velocity.x *= .8
		velocity.y *= .8
		
		body_ani.play("idle")
	move_and_slide()


func cooldown_reset():
	if Input.is_action_just_pressed("attack_down") or Input.is_action_just_pressed("attack_left") or Input.is_action_just_pressed("attack_right") or Input.is_action_just_pressed("attack_up"):
		shoot_timer = 0.08
 

func hurt():
	$hurt.stream = sounds.pick_random()
	$hurt.play()
	
	body_ani.hide()
	head_ani.hide()
	whole_ani.show()
	
	whole_ani.play("hurt")
	movable = false
	
	if self.soul_HP:
		soul_HP -= 0.5
	print("soul_HP: ", soul_HP)

func _on_whole_body_animation_finished() -> void:
	if whole_ani.animation == "hurt":
		body_ani.show()
		head_ani.show()
		whole_ani.hide()
		movable = true
	if whole_ani.animation == "dead":
		get_node("../Level_1").dead()
		self.queue_free()
	pass # Replace with function body.
