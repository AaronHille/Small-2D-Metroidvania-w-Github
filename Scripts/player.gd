extends CharacterBody2D

# [name] : [variable type], this is to define what variable type you want to use
# @export = variable is editable from inspector
@export var walk_spd : float = 200
@export var jump_height : float = 160

func _ready():
	pass

func _physics_process(delta : float) -> void:
	basic_move()
	
	move_and_slide()

func basic_move():
	# basic movement
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * walk_spd
	else:
		velocity.x = 0
