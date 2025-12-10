extends StaticBody2D

var HP = 25
@export var penny: Resource
@export var nickel: Resource
@export var dime: Resource
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.frame = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if HP <= 20 and HP > 15:
		$Sprite2D.frame = 1
	elif HP <= 15 and HP > 10:
		$Sprite2D.frame = 2
	elif HP <= 10 and HP > 5:
		$Sprite2D.frame = 3
	elif HP <= 5 and HP > 0:
		$Sprite2D.frame = 4
	elif HP <= 0:
		self.queue_free()
		
		var chance = randf()
		if chance > 0.89:
			instantiate_things(dime)
		elif chance > 0.8:
			instantiate_things(nickel)
		elif chance > 0.5:
			instantiate_things(penny)
	pass

func get_attacked(damage: int):
	HP -= damage

func instantiate_things(name: Resource):
	var instantiated_things = name.instantiate()
	get_node("/root").add_child(instantiated_things)
	
	var random_offset = Vector2(randf_range(-15, 15), randf_range(-15, 15))
	instantiated_things.position = self.position + random_offset
