extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$BGM.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("option_panel"):
		$UI/Control/option_panel.show()
		get_tree().paused = true
	pass 


func dead():
	$dead_bgm.play()
	get_tree().paused = true
	$UI/Control/end_panel.show()

func _on_end_button_pressed() -> void:
	$dead_bgm.stop()
	Global.reset()
	get_tree().paused = false
	get_tree().reload_current_scene()
	pass # Replace with function body.


func _on_win_finished() -> void:
	$ending_bgm.play()
	pass # Replace with function body.


func _on_boss_door_close_finished() -> void:
	$boss_bgm.play()
	pass # Replace with function body.


func _on_re_run_button_pressed() -> void:
	get_tree().paused = false
	Global.reset()
	get_tree().reload_current_scene()
	pass # Replace with function body.


func _on_continue_button_pressed() -> void:
	get_tree().paused = false
	$UI/Control/option_panel.hide()
	pass # Replace with function body.


func _on_captions_latency_timeout() -> void:
	$UI/Control/Label.hide()
	pass # Replace with function body.
