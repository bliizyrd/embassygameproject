extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().current_scene._end_minigame.call_deferred(true)
