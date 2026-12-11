extends CanvasLayer

signal on_transition_finish

@onready var animation_player: AnimationPlayer = $ColorRect/AnimationPlayer
@onready var color_rect: ColorRect = $ColorRect

func _ready() -> void:
	color_rect.visible = true
	animation_player.animation_finished.connect(_on_animation_finished)
	animation_player.play("transition from black")

func _on_animation_finished(anim_name):
	if anim_name == "transition from black":
		on_transition_finish.emit()
		await get_tree().process_frame
		color_rect.visible = false


func transition():
	color_rect.visible = true
	animation_player.play("transition from black")
