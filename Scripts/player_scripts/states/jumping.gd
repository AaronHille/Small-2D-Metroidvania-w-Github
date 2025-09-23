extends Node

class_name jumping


@onready var player := $"../.."
@onready var state := $".."




func _physics_process(delta : float) -> void:
	jump()
	animations()
	player.move_and_slide()


func jump():
	jump_logic(1)
		
	#single jumping
	if player.can_double_jump == false:
		if player.is_on_floor() and player.jump_count == 1:
			player.jump_count = -1
		elif player.is_on_floor() and player.jump_count == -1:
			player.jump_count = 0
			
	#double jumping
	elif player.can_double_jump == true:
		if !player.is_on_floor() and player.jump_count == 1:
			jump_logic(2)
		#if the player jumps twice
		if player.is_on_floor() and player.jump_count == 2:
			player.jump_count = -1
			if player.is_on_floor() and player.jump_count == -1:
				player.jump_count = 0


func animations():
	if state.is_jumping == true:
		if player.velocity.x < 0:
			player.anim_sprite.play("jump_left")
		elif player.velocity.x > 0:
			player.anim_sprite.play("jump_right")


func jump_logic(n : int):
	if n == 1:
		if player.is_on_floor() and Input.is_action_just_pressed("Jump") and player.jump_count == 0:
			player.velocity.y = player.jump_spd
			player.jump_count += 1
	elif n == 2:
		if Input.is_action_just_pressed("Jump"):
			player.velocity.y = player.jump_spd
			player.jump_count += 1
