extends Node2D

var chance1 = randf()
var chance2 = randf()
var location
var room
var door_areas = []
var door_walls = []
var doors = []
var enemies = []
var in_room = false
var has_enemies = true
var room2_spawned = false
var was_in_room3 = false
var room4_spawned = false
var was_in_room5 = false
var was_in_room6 = false
var was_in_room7 = false
var single_bomb = preload("res://scenes/items/single_bomb.tscn")
var double_bomb = preload("res://scenes/items/double_bomb.tscn")
var full_heart = preload("res://scenes/items/full_heart.tscn")
var half_heart = preload("res://scenes/items/half_heart.tscn")
var full_soul_heart = preload("res://scenes/items/full_soul_heart.tscn")
var half_soul_heart = preload("res://scenes/items/half_soul_heart.tscn")
var soy_milk = preload("res://scenes/items/soy_milk.tscn")
var ankh = preload("res://scenes/items/ankh.tscn")
var penny = preload("res://scenes/items/penny.tscn")
var nickel = preload("res://scenes/items/nickel.tscn")
var dime = preload("res://scenes/items/dime.tscn")

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if in_room:
		room_locker()
	
	if room == $room5/tile_area5 and not has_enemies and not was_in_room5:
		room5_spawning()
		was_in_room5 = true
	if room == $room3/tile_area3 and not has_enemies and not was_in_room3:
		room3_spawning()
		was_in_room3 = true
	if room == $room6/tile_area6 and not has_enemies and not was_in_room6:
		room6_spawning()
		was_in_room6 = true
	if room == $room7/tile_area7 and not has_enemies and not was_in_room7:
		get_node("../win").play()
		$room7/exit.show()
		$room7/exit.monitoring = true
		was_in_room7 = true
	if not room2_spawned:
		room2_spawning()
	if not room4_spawned:
		room4_spawning()
	pass


func _on_rightarea_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = 1154
		get_node("../player/Camera2D").limit_right = 2308
		body.position = Vector2(1330, 352)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 1154
		body.get_node("Camera2D").limit_right = 2308
		body.position = Vector2(1330, 352)
	pass # Replace with function body.


func _on_lowerarea_2_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = 0
		get_node("../player/Camera2D").limit_bottom = 751
		body.position = Vector2(575, 160)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 0
		body.get_node("Camera2D").limit_right = 751
		body.position = Vector2(575, 160)
	pass # Replace with function body.


func _on_upperarea_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = -706
		get_node("../player/Camera2D").limit_bottom = 0
		body.position = Vector2(575, -173)
		
		get_node("../treasure_room").play()
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_top = -706
		body.get_node("Camera2D").limit_bottom = 0
		body.position = Vector2(575, -173)
		
		get_node("../treasure_room").play()
	pass # Replace with function body.


func _on_tile_area_3_body_entered(body: Node2D) -> void:
	chance1 = randf()
	chance2 = randf()
	location = Vector2(1732, 370)
	
	if (body.name == "player" or body.name == "re_born_player") and not was_in_room3 and not in_room:
		get_node("../door_close").play()
		$room3/lower_door/AnimationPlayer.play("door_disabled")
		$room3/left_door/AnimationPlayer.play("door_disabled")
		$room3/right_door/AnimationPlayer.play("door_disabled")
		$room3/enemies/tracer1.is_chasing = true
		$room3/enemies/tracer2.is_chasing = true
		$room3/enemies/tracer3.is_chasing = true
		$room3/enemies/tracer4.is_chasing = true
		$room3/enemies/tracer5.is_chasing = true
		$room3/enemies/tracer6.is_chasing = true
		$room3/enemies/tracer7.is_chasing = true
		$room3/enemies/tracer8.is_chasing = true
	
		in_room = true
		room = $room3/tile_area3
		door_areas = [$room3/leftarea3, $room3/rightarea3, $room3/lowerarea3]
		door_walls = [$room3/walls/door_wall/CollisionShape2D, $room3/walls/door_wall2/CollisionShape2D, $room3/walls/door_wall3/CollisionShape2D]
		doors = [$room3/left_door/AnimationPlayer, $room3/right_door/AnimationPlayer, $room3/lower_door/AnimationPlayer]
	pass # Replace with function body.


func _on_leftarea_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = 0
		get_node("../player/Camera2D").limit_right = 1154
		body.position = Vector2(975, 352)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 0
		body.get_node("Camera2D").limit_right = 1154
		body.position = Vector2(975, 352)
	pass # Replace with function body.


func _on_rightarea_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = 2308
		get_node("../player/Camera2D").limit_right = 3462
		body.position = Vector2(2470, 352)
		
		get_node("../BGM").stop()
		get_node("../shop_bgm").play()
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 2308
		body.get_node("Camera2D").limit_right = 3462
		body.position = Vector2(2470, 352)
		
		get_node("../BGM").stop()
		get_node("../shop_bgm").play()
	pass # Replace with function body.


func _on_leftarea_4_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = 1154
		get_node("../player/Camera2D").limit_right = 2308
		body.position = Vector2(2150, 352)
		
		get_node("../shop_bgm").stop()
		get_node("../BGM").play()
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 1154
		body.get_node("Camera2D").limit_right = 2308
		body.position = Vector2(2150, 352)
		
		get_node("../shop_bgm").stop()
		get_node("../BGM").play()
	pass # Replace with function body.


func _on_tile_area_5_body_entered(body: Node2D) -> void:
	chance1 = randf()
	location = Vector2(-575, 364)
	
	if (body.name == "player" or body.name == "re_born_player") and not was_in_room5 and not in_room:
		get_node("../door_close").play()
		$room5/right_door/AnimationPlayer.play("door_disabled")
		$room5/enemies/normal_fly.is_chasing = true
		$room5/enemies/normal_fly2.is_chasing = true
		$room5/enemies/normal_fly3.is_chasing = true
		$room5/enemies/normal_fly4.is_chasing = true
		$room5/enemies/shooting_fly.is_chasing = true
		
		in_room = true
		room = $room5/tile_area5
		door_areas = [$room5/rightarea5]
		door_walls = [$room5/walls/door_wall/CollisionShape2D]
		doors = [$room5/right_door/AnimationPlayer]
	pass # Replace with function body.


func _on_rightarea_5_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = 0
		get_node("../player/Camera2D").limit_right = 1154
		body.position = Vector2(160, 352)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = 0
		body.get_node("Camera2D").limit_right = 1154
		body.position = Vector2(160, 352)
	pass # Replace with function body.


func _on_leftarea_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_left = -1154
		get_node("../player/Camera2D").limit_right = 0
		body.position = Vector2(-160, 352)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_left = -1154
		body.get_node("Camera2D").limit_right = 0
		body.position = Vector2(-160, 352)
	pass # Replace with function body.


func _on_lowerarea_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = 751
		get_node("../player/Camera2D").limit_bottom = 1908
		body.position = Vector2(1732, 918)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_top = 751
		body.get_node("Camera2D").limit_bottom = 1908
		body.position = Vector2(1732, 918)
	pass # Replace with function body.


func _on_upperarea_6_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = 0
		get_node("../player/Camera2D").limit_bottom = 751
		body.position = Vector2(1732, 567)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_top = 0
		body.get_node("Camera2D").limit_bottom = 751
		body.position = Vector2(1732, 567)
	pass # Replace with function body.


func _on_tile_area_6_body_entered(body: Node2D) -> void:
	chance1 = randf()
	chance2 = randf()
	location = Vector2(1731, 1311)
	
	if (body.name == "player" or body.name == "re_born_player") and not was_in_room6 and not in_room:
		get_node("../door_close").play()
		$room6/upper_door/AnimationPlayer.play("door_disabled")
		$room6/boss_door/AnimationPlayer.play("door_disabled")
		$room6/enemies/shooting_fly.is_chasing = true
		$room6/enemies/restore_tracer1.is_chasing = true
		$room6/enemies/restore_tracer2.is_chasing = true
		
		in_room = true
		room = $room6/tile_area6
		door_areas = [$room6/upperarea6, $room6/lowerarea6]
		door_walls = [$room6/walls/door_wall/CollisionShape2D]
		doors = [$room6/upper_door/AnimationPlayer, $room6/boss_door/AnimationPlayer]
	pass # Replace with function body.


func _on_lowerarea_6_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = 1908
		get_node("../player/Camera2D").limit_bottom = 2657
		body.position = Vector2(1732, 2067)
		
		get_node("../BGM").stream_paused = true
		get_node("../boss_door_close").play()
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_top = 1908
		body.get_node("Camera2D").limit_bottom = 2657
		body.position = Vector2(1732, 2067)
		
		get_node("../BGM").stream_paused = true
		get_node("../boss_door_close").play()
	pass # Replace with function body.


func _on_tile_area_7_body_entered(body: Node2D) -> void:
	if (body.name == "player" or body.name == "re_born_player") and not was_in_room7 and not in_room:
		was_in_room7 = true
		$room7/boss_door/AnimationPlayer.play("door_disabled")
		$room7/enemy/boss1.is_chasing = true
		
		in_room = true
		room = $room7/tile_area7
		door_areas = [$room7/upperarea7]
		door_walls = []
		doors = [$room7/boss_door/AnimationPlayer]
	pass # Replace with function body.


func _on_upperarea_7_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_node("../player/Camera2D").limit_top = 751
		get_node("../player/Camera2D").limit_bottom = 1908
		body.position = Vector2(1732, 1730)
	elif body.name == "re_born_player":
		body.get_node("Camera2D").limit_top = 751
		body.get_node("Camera2D").limit_bottom = 1908
		body.position = Vector2(1732, 1730)
	pass # Replace with function body.


func room_locker():
	for body in room.get_overlapping_bodies():
		if body is CharacterBody2D and body.name != "player" and body.name != "re_born_player":
			has_enemies = true
			break
		else:
			has_enemies = false
	
	if has_enemies:
		for door_area in door_areas:
				door_area.monitoring = false
	else:
		get_node("../door_open").play()
		for door_wall in door_walls:
			door_wall.disabled = true
		for door in doors:
			door.play("door_abled")
		for door_area in door_areas:
				door_area.monitoring = true
			
		in_room = false


func instantiate_things(name: Resource, location: Vector2, price):
	var instantiated_things = name.instantiate()
	get_node("/root").add_child(instantiated_things)
	
	if instantiated_things.has_method("set_price"):
		instantiated_things.set_price(price)
	instantiated_things.position = location


func room5_spawning():
	if chance1 > 0.7:
		instantiate_things(double_bomb, location, null)
	else:
		instantiate_things(single_bomb, location, null)


func room3_spawning():
	if chance1 > 0.8:
		instantiate_things(full_soul_heart, location, null)
	elif chance1 > 0.75:
		instantiate_things(half_soul_heart, location, null)
	elif chance1 > 0.6:
		instantiate_things(full_heart, location, null)
	
	if chance2 > 0.6:
		instantiate_things(full_heart, location, null)
	else:
		instantiate_things(half_heart, location, null)
	pass # Replace with function body.


func room6_spawning():
	var location1 = location + Vector2(-110, 0)
	var location2 = location + Vector2(110, 0)
	
	if chance1 > 0.8:
		instantiate_things(dime, location1, null)
	elif chance1 > 0.75:
		instantiate_things(nickel, location1, null)
	else:
		instantiate_things(penny, location1, null)
	
	if chance2 > 0.6:
		instantiate_things(full_heart, location2, null)
	elif chance2 > 0.2:
		instantiate_things(half_heart, location2, null)


func room2_spawning():
	location = Vector2(573, -535)
	if chance1 > 0.5:
		instantiate_things(soy_milk, location, null)
	else:
		instantiate_things(ankh, location, null)
	room2_spawned = true


func room4_spawning():
	var location1 = Vector2(2769, 459)
	var location2 = Vector2(3018, 459)
	if chance1 > 0.7:
		instantiate_things(full_soul_heart, location1, 13)
	elif chance1 > 0.6:
		instantiate_things(single_bomb, location1, 13)
	elif chance1 > 0.3:
		instantiate_things(half_soul_heart, location1, 13)
	else:
		instantiate_things(half_heart, location1, 13)
	
	if chance2 > 0.65:
		instantiate_things(double_bomb, location2, 5)
	else:
		instantiate_things(full_heart, location2, 5)
	
	room4_spawned = true


func _on_exit_body_entered(body: Node2D) -> void:
	get_node("../UI/Control/final_panel").show()
	get_node("../UI/Control/final_text").show()
	get_node("../UI/Control/AnimationPlayer").play("ending")
	pass # Replace with function body.
