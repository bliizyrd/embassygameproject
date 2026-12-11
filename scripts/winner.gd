extends Node2D

func _ready() -> void:
	Transitionscreen.transition()
	await Transitionscreen.on_transition_finish
	Globalscript.lives = 3
	Globalscript.minigames_done = 0
	Globalscript.coins = 0 
	Globalscript.retry = false
	$"winnerscreenbackground/mainmenu".pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main menu.tscn")
