extends Area2D

var item_name

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if self.is_in_group("soy_milk"):
		item_name = "soy_milk"
	if self.is_in_group("ankh"):
		item_name = "Ankh"
	$AnimationPlayer.play("idle")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" or body.name == "re_born_player":
		body.pick_item(item_name)
		get_node("/root/Level_1/pick_item").play()
	self.queue_free()
	pass # Replace with function body.
