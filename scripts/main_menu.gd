extends Node2D


func _ready() -> void:
	Transitionscreen.transition()
	await Transitionscreen.on_transition_finish



func _on_start_pressed() -> void:
	Globalscript.reset_run()
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")



func _on_quit_pressed() -> void:
	get_tree().quit()
