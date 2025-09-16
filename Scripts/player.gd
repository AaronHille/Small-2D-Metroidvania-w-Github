extends CharacterBody2D


# [name] : [variable type], this is to define what variable type you want to use
# @export = variable is editable from inspector
@export var float_height : int = 3
@export var walk_spd : float = 100
@export var jump_spd : float = -80
@export var gravity : float = 5.5
var jump_count : int = 0


func _ready():
	pass

func _physics_process(delta : float) -> void:
	basic_move()
	velocity.y += gravity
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
