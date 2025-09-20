extends Node

class_name idle


@onready var player := $"../.."




func _process(float) -> void:
	player.anim_sprite.play("idle")
