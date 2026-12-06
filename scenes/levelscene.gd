extends Node2D

@onready var lifeiconcontainer: HBoxContainer = $lifeiconcontainer
@onready var lifeicon: TextureRect = $lifeiconcontainer/lifeicon
@onready var lifeicon2: TextureRect = $lifeiconcontainer/lifeicon2
@onready var lifeicon3: TextureRect = $lifeiconcontainer/lifeicon3
@onready var lifeicon4: TextureRect = $lifeiconcontainer/lifeicon4
@onready var lifeicon5: TextureRect = $lifeiconcontainer/lifeicon5
@onready var level: RichTextLabel = $level
@onready var timer: RichTextLabel = $timer
@onready var anim: AnimationPlayer = $timer/AnimationPlayer

var time

func _ready() -> void:
	await Timer(4.0)

	if Globalscript.lives <= 0:
		get_tree().change_scene_to_file("res://scenes/loserscreen.tscn")
		return

	if Globalscript.minigames_done < 2: 
		Globalscript.minigames_done = max(Globalscript.minigames_done + 1, 1)
		get_tree().change_scene_to_file("res://scenes/minigame_" + str(Globalscript.minigames_done) + ".tscn")

	else:
		get_tree().change_scene_to_file("res://scenes/winscreen.tscn")


func _process(delta: float) -> void: 
	match Globalscript.lives: 


			4:
				lifeicon.hide()
			3:
				lifeicon.hide()
				lifeicon2.hide()
			2:
				lifeicon.hide()
				lifeicon2.hide()
				lifeicon3.hide()
			1:
				lifeicon.hide()
				lifeicon2.hide()
				lifeicon3.hide()
				lifeicon4.hide()
			0:
				lifeiconcontainer.hide() 
	timer.text=str(time) 
	level.text= "Level" + str(Globalscript.minigames_done) 


func Timer(start_time: float): 


	time = start_time 
	while  time > 0.0: 
			await wait(0.1) 
			time -= 0.1 


	return 

func wait(seconds: float) -> void: 
	await get_tree().create_timer(seconds).timeout
