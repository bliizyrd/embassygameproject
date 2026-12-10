extends Node

var minigames_done = 0 # track how many minigames done
var coins = 0 # track how many coins in total, also affecting coinicon appearing
var collected_coins: Array = [] # an ID of coins that got picked up
var retry = false
var lives = 3

func reset_run() -> void:
	minigames_done = 0
	coins = 0
	collected_coins.clear()
	retry = false
	lives = 3
