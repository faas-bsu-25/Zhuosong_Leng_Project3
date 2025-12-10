extends StaticBody2D

@export var penny: Resource
@export var nickel: Resource
@export var dime: Resource

func get_bomb_attacked(damage: int):
	self.queue_free()
	
	var chance = randf()
	if chance > 0.89:
		instantiate_things(dime)
	elif chance > 0.8:
		instantiate_things(nickel)
	elif chance > 0.6:
		instantiate_things(penny)


func instantiate_things(name: Resource):
	var instantiated_things = name.instantiate()
	get_node("/root").add_child(instantiated_things)
	
	var random_offset = Vector2(randf_range(-15, 15), randf_range(-15, 15))
	instantiated_things.position = self.position + random_offset
