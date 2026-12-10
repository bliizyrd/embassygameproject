extends Area2D

@export var stage_number = 1

func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().current_scene.reach_stage(stage_number)
