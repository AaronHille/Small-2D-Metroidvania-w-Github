extends Node

class_name idle

@onready var anim__sprite := $AnimatedSprite2D




func _process(float) -> void:
	anim__sprite.play("idle")
