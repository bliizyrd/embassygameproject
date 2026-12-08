extends Area2D



func _on_body_entered(player: Node2D) -> void:
	if player is CharacterBody2D:
		Globalscript.coins += 1
		queue_free()
