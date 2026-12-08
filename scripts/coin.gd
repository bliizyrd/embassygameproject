extends Area2D

var coin_id = ""

func _ready() -> void:
	coin_id = get_tree().current_scene.scene_file_path + "/" + str(name)
	if Globalscript.collected_coins.has(coin_id):
		queue_free() # already collected coins will not reappear
		return
	add_to_group("coin")

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		Globalscript.collected_coins.append(coin_id)
		Globalscript.coins += 1
		queue_free()
