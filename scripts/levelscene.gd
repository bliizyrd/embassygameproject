extends Node2D

@onready var coiniconcontainer: HBoxContainer = $coiniconcontainer
@onready var coinicon: TextureRect = $coiniconcontainer/coinicon
@onready var coinicon2: TextureRect = $coiniconcontainer/coinicon2
@onready var coinicon3: TextureRect = $coiniconcontainer/coinicon3
@onready var coinicon4: TextureRect = $coiniconcontainer/coinicon4
@onready var coinicon5: TextureRect = $coiniconcontainer/coinicon5
@onready var level: RichTextLabel = $level
@onready var timer: RichTextLabel = $timer
@onready var hearticon: TextureRect = $hearticoncontainer/hearticon
@onready var hearticon2: TextureRect = $hearticoncontainer/hearticon2
@onready var hearticon3: TextureRect = $hearticoncontainer/hearticon3
@onready var hearticoncontainer: HBoxContainer = $hearticoncontainer

var time

func _ready() -> void:
	
	var was_retry = Globalscript.retry
	if was_retry:
		Globalscript.retry = false
		Globalscript.lives -= 1
	
	Transitionscreen.transition()
	await Timer(4.0)
	
	
	
	if Globalscript.lives <= 0:
		get_tree().change_scene_to_file("res://scenes/loser.tscn")
		return
	elif was_retry:
		get_tree().change_scene_to_file("res://scenes/minigame_" + str(Globalscript.minigames_done) + ".tscn")
		return
	elif Globalscript.minigames_done < 2: 
		Globalscript.minigames_done += 1
		get_tree().change_scene_to_file("res://scenes/minigame_" + str(Globalscript.minigames_done) + ".tscn")
	elif Globalscript.coins >= 4:
		get_tree().change_scene_to_file("res://scenes/winner.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/loser.tscn")


func _process(_delta: float) -> void: 
	var icons = [coinicon, coinicon2, coinicon3, coinicon4, coinicon5]
	for i in icons.size():
		icons[i].modulate.a = 1.0 if i < Globalscript.coins else 0.25
	var heart_icons = [hearticon, hearticon2, hearticon3]
	for i in heart_icons.size():
		heart_icons[i].modulate.a = 1.0 if i < Globalscript.lives else 0.25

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
