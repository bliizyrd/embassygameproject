extends Node

var minigames_done = 0 # track how many minigames done
var coins = 0 # track how many coins in total, also affecting coinicon appearing

func reset_run() -> void:
	minigames_done = 0
	coins = 0
