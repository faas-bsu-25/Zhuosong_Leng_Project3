extends CharacterBody2D

var HP = 3
var soul_HP = 0
const SPEED = 19990
var revised_damage
var shoot_cooldown = 0.4
var shoot_timer = 0.0
var shootable = true
var left_shooting = true
var right_shooting = false
var movable = true
var re_born = false
var is_dead = false
var sounds = [preload("res://sounds/Isaac_Hurt_Grunt0.mp3"), 
			preload("res://sounds/Isaac_Hurt_Grunt1.mp3"), 
			preload("res://sounds/Isaac_Hurt_Grunt2.mp3")]

@onready var body_ani = $body
@onready var head_ani = $head
@onready var whole_ani = $whole_body
@onready var Ankh = $Ankh
@onready var soy_milk = $soy_milk

@export var tears: Resource
@export var bomb: Resource
@export var re_born_player: Resource


func _ready() -> void:
	Global.player = self
	self.z_index = 1
	
	$soy_milk_icon.hide()
	$ankh_icon.hide()
	soy_milk.hide()
	Ankh.hide()
	whole_ani.hide()
	body_ani.play("idle")
	head_ani.play("face_idle")


func _physics_process(delta: float) -> void:
	get_node("../UI").update_hearts(HP, soul_HP)
	
	if not movable:
		return
	
	#Handle death
	if HP <= 0 and soul_HP <= 0 and not is_dead:
		is_dead = true
		movable = false
		
		body_ani.hide()
		head_ani.hide()
		whole_ani.show()
		whole_ani.play("dead")
		$dead.play()
	
	#Handle bomb placing
	if Input.is_action_just_pressed("place_bomb") and Global.bombs_collected > 0:
		Global.consume_bomb()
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
		if revised_damage:
			instantiated_tears.damage = revised_damage
		
		if shootable:
			instantiated_tears.dir(atk_dir)
			get_node("/root").add_child(instantiated_tears)
		
		if atk_dir.x > 0:
			instantiated_tears.is_horizontal_shooting = true
			head_ani.play("right_attack")
			
			soy_milk.flip_h = false
			soy_milk.play("left_right_attack")
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(50, 7)
			else:
				instantiated_tears.position = self.position + Vector2(50, -7)
		elif atk_dir.x < 0:
			instantiated_tears.is_horizontal_shooting = true
			head_ani.play("left_attack")
			
			soy_milk.flip_h = true
			soy_milk.play("left_right_attack")
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(-50, -7)
			else:
				instantiated_tears.position = self.position + Vector2(-50, 7)
		elif atk_dir.y > 0:
			instantiated_tears.is_horizontal_shooting = false
			head_ani.play("downward_attack")
			
			soy_milk.play("up_down_attack")
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(-7, 30)
			else:
				instantiated_tears.position = self.position + Vector2(7, 30)
		elif atk_dir.y < 0:
			instantiated_tears.is_horizontal_shooting = false
			head_ani.play("upward_attack")
			
			soy_milk.play("up_down_attack")
			if left_shooting:
				instantiated_tears.position = self.position + Vector2(7, -40)
			else:
				instantiated_tears.position = self.position + Vector2(-7, -40)
	else:
		if direction:
			if direction.x > 0:
				Ankh.flip_h = false
				soy_milk.flip_h = false
				Ankh.play("left_right")
				soy_milk.play("left_right_idle")
				
				head_ani.play("face_right")
			elif direction.x < 0:
				Ankh.flip_h = true
				soy_milk.flip_h = true
				Ankh.play("left_right")
				soy_milk.play("left_right_idle")
				
				head_ani.play("face_left")
			elif direction.y > 0:
				Ankh.play("down")
				soy_milk.play("up_down_idle")
				
				head_ani.play("face_idle")
			elif direction.y < 0:
				soy_milk.play("up_down_idle")
				
				head_ani.play("face_up")
		else:
			soy_milk.play("up_down_idle")
			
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
			Ankh.flip_h = true
			Ankh.play("left_right")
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
	if is_dead:
		return
	
	$hurt.stream = sounds.pick_random()
	$hurt.play()
	
	body_ani.hide()
	head_ani.hide()
	whole_ani.show()
	
	whole_ani.play("hurt")
	movable = false
	
	if self.soul_HP:
		soul_HP -= 0.5
	elif self.HP:
		HP -= 0.5
	print("HP: ", HP, "soul_HP: ", soul_HP)

func _on_whole_body_animation_finished() -> void:
	if whole_ani.animation == "hurt":
		body_ani.show()
		head_ani.show()
		whole_ani.hide()
		movable = true
	if whole_ani.animation == "dead":
		if re_born:
			re_born = false
			$respawn.play()
			var instantiated_re_born_player = re_born_player.instantiate()
			get_node("/root").add_child(instantiated_re_born_player)
			instantiated_re_born_player.position = self.position
			
			var new_cam = instantiated_re_born_player.get_node("Camera2D")
			var old_cam = self.get_node("Camera2D")

			# Copy limits
			new_cam.limit_left = old_cam.limit_left
			new_cam.limit_right = old_cam.limit_right
			new_cam.limit_top = old_cam.limit_top
			new_cam.limit_bottom = old_cam.limit_bottom
		else:
			get_node("../").dead()
		self.queue_free()
	if whole_ani.animation == "get_item":
		if $ankh_icon.visible == true:
			body_ani.show()
			head_ani.show()
			Ankh.show()
			$ankh_icon.hide()
			whole_ani.hide()
		if $soy_milk_icon.visible == true:
			body_ani.show()
			head_ani.show()
			soy_milk.show()
			$soy_milk_icon.hide()
			whole_ani.hide()
		movable = true
	pass # Replace with function body.


func pick_item(name: String):
	movable = false
	if name == "Ankh":
		body_ani.hide()
		head_ani.hide()
		whole_ani.show()
		$ankh_icon.show()
		whole_ani.play("get_item")
		
		re_born = true
		get_node("../captions_latency").start()
		get_node("../UI/Control/Label").show()
		get_node("../UI/Control/Label").text = "You Can Rebirth When You Die"
	if name == "soy_milk":
		body_ani.hide()
		head_ani.hide()
		whole_ani.show()
		$soy_milk_icon.show()
		whole_ani.play("get_item")
		
		shoot_cooldown = 0.2
		revised_damage = 3
		get_node("../captions_latency").start()
		get_node("../UI/Control/Label").show()
		get_node("../UI/Control/Label").text = "Shooting Speed Increasing!"
