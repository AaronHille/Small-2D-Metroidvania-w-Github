extends Node

class_name idle


@onready var player := $"../.."
@onready var state := $".."




func _process(float) -> void:
	if state.is_idle == true:
		player.anim_sprite.play("idle")
