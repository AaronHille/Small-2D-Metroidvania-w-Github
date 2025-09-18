extends Node

@onready var anim_sprite := $AnimatedSprite2D


func _ready():
	pass

func _process(float) -> void:
	anim_sprite.play("idle")
