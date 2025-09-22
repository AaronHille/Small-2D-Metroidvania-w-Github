extends Node

class_name jumping


@onready var player := $"../.."
@onready var state := $".."




func _physics_process(delta : float) -> void:
	jump()
	animations()
	player.move_and_slide()


func jump():
	if player.is_on_floor() and Input.is_action_just_pressed("Jump") and player.jump_count == 0:
		player.velocity.y = player.jump_spd
		player.jump_count += 1
		
	#single jumping
	if player.can_double_jump == false:
		if player.is_on_floor() and player.jump_count == 1:
			player.jump_count = -1
		elif player.is_on_floor() and player.jump_count == -1:
			player.jump_count = 0
	
	#double jumping
	elif player.can_double_jump == true:
		pass


func animations():
	if state.is_jumping == true:
		if player.velocity.x < 0:
			player.anim_sprite.play("jump_left")
		elif player.velocity.x > 0:
			player.anim_sprite.play("jump_right")
