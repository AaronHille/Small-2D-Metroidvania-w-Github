extends CharacterBody2D


# [name] : [variable type], this is to define what variable type you want to use
# @export = variable is editable from inspector
@export var float_height : int = 3
@export var walk_spd : float = 100
@export var jump_spd : float = -80
@export var gravity : float = 5.5
var jump_count : int = 0

@onready var anim_sprite := $AnimatedSprite2D
var l_turn : bool = false
var r_turn : bool = false




func _ready():
	pass

func _physics_process(delta : float) -> void:
	basic_move()
	velocity.y += gravity
	animations()
	move_and_slide()




func basic_move():
	# left & right
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * walk_spd
	else:
		velocity.x = 0
	
	# jumping
	if Input.is_action_just_pressed("Jump") and jump_count == 0:
		velocity.y = jump_spd
		jump_count += 1
	# single jumping
	if is_on_floor() and jump_count == 1:
		jump_count = -1
	elif is_on_floor() and jump_count == -1:
		jump_count = 0

func animations():
	if velocity.x < 0 and !l_turn:
		anim_sprite.play("turn_left")
		l_turn = true
		if r_turn == true:
			r_turn = false
	elif velocity.x > 0 and !r_turn:
		anim_sprite.play("turn_right")
		r_turn = true
		if l_turn == true:
			l_turn = false


func player_states():
	pass
