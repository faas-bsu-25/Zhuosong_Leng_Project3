extends StaticBody2D

var full_heart = preload("res://scenes/items/full_heart.tscn")
var half_heart = preload("res://scenes/items/half_heart.tscn")
var full_soul_heart = preload("res://scenes/items/full_soul_heart.tscn")
var half_soul_heart = preload("res://scenes/items/half_soul_heart.tscn")

@export var penny: Resource
@export var nickel: Resource
@export var dime: Resource
@export var gravel: Resource


func get_bomb_attacked(damage: int):
	call_deferred("queue_free")

	if randf() > 0.5:
		return

	var chance = randf()

	# Hearts
	if chance > 0.95:
		instantiate_item(full_soul_heart)
	elif chance > 0.94:
		instantiate_item(half_soul_heart)
	elif chance > 0.91:
		instantiate_item(full_heart)
	elif chance > 0.90:
		instantiate_item(half_heart)

	# Coins
	elif chance > 0.89:
		instantiate_item(dime)
	elif chance > 0.80:
		instantiate_item(nickel)
	elif chance > 0.50:
		instantiate_item(penny)

	# Always spawn gravel
	instantiate_item(gravel)




func instantiate_item(resource: Resource):
	call_deferred("_spawn_item", resource)


func _spawn_item(resource: Resource):
	var item = resource.instantiate()
	get_node("/root").add_child(item)

	var offset = Vector2(randf_range(-15, 15), randf_range(-15, 15))
	item.position = self.position + offset
