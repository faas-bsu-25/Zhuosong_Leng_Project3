extends Node2D

@export var scene_to_load: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$main_menu_bgm.play()
	$UI/Control/start_panel.show()
	$UI/Control/end_panel.hide()
	$UI/Control/AnimationPlayer.play("start")
	$UI/Control/start_panel/start_button/AnimatedSprite2D.play("default")
	$UI/Control/start_panel/fly.play("default")
	$UI/Control/start_panel/fly_shadow.play("default")
	$UI/Control/start_panel/fly2.play("default")
	$UI/Control/start_panel/fly_shadow2.play("default")
	pass # Replace with function body.


func _on_start_button_pressed() -> void:
	$page_turn.play()
	get_tree().change_scene_to_file(scene_to_load)
	pass # Replace with function body.
