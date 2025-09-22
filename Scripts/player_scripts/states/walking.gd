extends Node

class_name walking


@onready var player := $"../.."
@onready var state := $".."




@warning_ignore("unused_parameter") # this is because i'm not using the "delta" float
func _physics_process(delta : float) -> void:
	move()
	player.velocity.y += player.gravity
	animations()
	player.move_and_slide()


func move():
	var direction := Input.get_axis("Left", "Right")
	if direction:
		player.velocity.x = direction * player.walk_spd
	else:
		player.velocity.x = 0


func animations():
	if state.is_walking == true:
		if player.velocity.x < 0 and !player.l_turn:
			player.anim_sprite.play("turn_left")
			player.l_turn = true
			if player.r_turn == true:
				player.r_turn = false
		elif player.velocity.x > 0 and !player.r_turn:
			player.anim_sprite.play("turn_right")
			player.r_turn = true
			if player.l_turn == true:
				player.l_turn = false
		
		#facing correct direction whilst player is airborne
		elif !player.is_on_floor() and player.velocity.x < 0:
			player.anim_sprite.play("jump_left")
		elif !player.is_on_floor() and player.velocity.x > 0:
			player.anim_sprite.play("jump_right")
