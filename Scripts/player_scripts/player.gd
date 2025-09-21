extends CharacterBody2D


# [name] : [variable type], this is to define what variable type you want to use
# @export = variable is editable from inspector
@export var float_height : int = 3
@export var walk_spd : float = 65
@export var jump_spd : float = -55
@export var can_double_jump : bool = false
@export var gravity : float = 4.45
var jump_count : int = 0

@onready var anim_sprite := $AnimatedSprite2D
var l_turn : bool = false
var r_turn : bool = false




func _ready():
	pass

func _physics_process(delta : float) -> void:
	pass




func basic_move():
	# jumping
	if Input.is_action_just_pressed("Jump") and jump_count == 0:
		velocity.y = jump_spd
		jump_count += 1
	# single jumping
	if is_on_floor() and jump_count == 1:
		jump_count = -1
	elif is_on_floor() and jump_count == -1:
		jump_count = 0
