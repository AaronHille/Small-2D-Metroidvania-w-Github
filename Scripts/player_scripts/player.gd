extends CharacterBody2D


# [name] : [variable type], this is to define what variable type you want to use
# @export = variable is editable from inspector
@export var float_height : int = 3
@export var walk_spd : float = 65
@export var jump_spd : float = -55
@export var gravity : float = 4.45
var jump_count : int = 0

@export var double_jump_active : bool = false
@export var can_double_jump : bool = false

@onready var anim_sprite := $AnimatedSprite2D
var l_turn : bool = false
var r_turn : bool = false




func _ready():
	pass

@warning_ignore("unused_parameter")
func _physics_process(delta : float) -> void:
	pass
