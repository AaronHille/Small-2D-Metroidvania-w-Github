extends Node

class_name idle


@onready var player := $"../.."
@onready var state := $".."




func _process(float) -> void:
	if state.is_idle == true:
		if !Input.is_action_pressed("Left") or !Input.is_action_pressed("Right"):
			player.anim_sprite.play("idle")
