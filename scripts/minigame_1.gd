extends Node2D

@onready var themedtimer: Node2D = $themedtimer

@export var duration = 10.0 #seconds the minigame lasts for

var timer_end = false
var finished = false

func _ready() -> void:
	Transitionscreen.transition()
	await themedtimer.Timer(duration)
	_end_minigame(true)


func _process(_delta: float) -> void:
	if not finished and get_tree().get_nodes_in_group("coin").is_empty():
		_end_minigame(false)


func _end_minigame(retry: bool) -> void:
	if finished:
		return
	finished = true
	Globalscript.retry = retry
	get_tree().change_scene_to_file("res://scenes/levelscene.tscn")
