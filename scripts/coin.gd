extends Area2D

@export var required_stage = 0
var coin_id = ""

func _ready() -> void:
	coin_id = get_tree().current_scene.scene_file_path + "/" + str(name)
	if Globalscript.collected_coins.has(coin_id):
		queue_free() # already collected coins will not reappear
		return
	add_to_group("coin")

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var stage = get_tree().current_scene.get("stage")
		if stage != null and stage < required_stage:
				return
		Globalscript.collected_coins.append(coin_id)
		Globalscript.coins += 1
		queue_free()

func _process(_delta: float) -> void:
	var stage = get_tree().current_scene.get("stage")
	modulate.a = 1.0 if (stage == null or stage >= required_stage) else 0.4
