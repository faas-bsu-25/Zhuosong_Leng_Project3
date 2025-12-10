extends CanvasLayer


@export var heart_1: TextureRect
@export var heart_2: TextureRect
@export var heart_3: TextureRect
@export var full_heart: Texture2D
@export var half_heart: Texture2D
@export var hollow_heart: Texture2D
@export var full_soul_heart: Texture2D
@export var half_soul_heart: Texture2D

func _ready() -> void:
	Global.coin_changed.connect(show_coins)
	Global.bomb_changed.connect(show_bombs)
	show_coins()
	show_bombs()

func _process(delta: float) -> void:
	show_coins()
	show_bombs()

func show_coins():
	$Control/items/coin_num.text = str(Global.coins_collected)

func show_bombs():
	$Control/items/bomb_num.text = str(Global.bombs_collected)

func update_hearts(current_hp, current_soul_hp):
	if current_hp == 3:
		heart_handler(full_heart, full_heart, full_heart)
	elif current_hp == 2.5:
		heart_handler(full_heart, full_heart, half_heart)
	elif current_hp == 2:
		heart_handler(full_heart, full_heart, hollow_heart)
	elif current_hp == 1.5:
		heart_handler(full_heart, half_heart, hollow_heart)
	elif current_hp == 1:
		heart_handler(full_heart, hollow_heart, hollow_heart)
	elif current_hp == 0.5:
		heart_handler(half_heart, hollow_heart, hollow_heart)
	elif current_hp == 0:
		heart_handler(hollow_heart, hollow_heart, hollow_heart)
	else:
		heart_handler(null, null, null)
	
	if current_soul_hp == 0:
		soul_heart_handler(null, null, null, null, null)
	elif current_soul_hp == 0.5:
		soul_heart_handler(half_soul_heart, null, null, null, null)
	elif current_soul_hp == 1:
		soul_heart_handler(full_soul_heart, null, null, null, null)
	elif current_soul_hp == 1.5:
		soul_heart_handler(full_soul_heart, half_soul_heart, null, null, null)
	elif current_soul_hp == 2:
		soul_heart_handler(full_soul_heart, full_soul_heart, null, null, null)
	elif current_soul_hp == 2.5:
		soul_heart_handler(full_soul_heart, full_soul_heart, half_soul_heart, null, null)
	elif current_soul_hp == 3:
		soul_heart_handler(full_soul_heart, full_soul_heart, full_soul_heart, null, null)
	elif current_soul_hp == 3.5:
		soul_heart_handler(full_soul_heart, full_soul_heart, full_soul_heart, half_soul_heart, null)
	elif current_soul_hp == 4:
		soul_heart_handler(full_soul_heart, full_soul_heart, full_soul_heart, full_soul_heart, null)
	elif current_soul_hp == 4.5:
		soul_heart_handler(full_soul_heart, full_soul_heart, full_soul_heart, full_soul_heart, half_soul_heart)
	elif current_soul_hp == 3.5:
		soul_heart_handler(full_soul_heart, full_soul_heart, full_soul_heart, full_soul_heart, full_soul_heart)


func heart_handler(heart1, heart2, heart3):
	heart_1.texture = heart1
	heart_2.texture = heart2
	heart_3.texture = heart3


func soul_heart_handler(heart1, heart2, heart3, heart4, heart5):
	$Control/heart/soul_heart1.texture = heart1
	$Control/heart/soul_heart2.texture = heart2
	$Control/heart/soul_heart3.texture = heart3
	$Control/heart/soul_heart4.texture = heart4
	$Control/heart/soul_heart5.texture = heart5
