extends Node

class_name states


enum States {IDLE, WALKING, JUMPING, DASH} #holds all of the states

var state = States.IDLE
@onready var player := $"../.."
@export var is_idle : bool = true
@export var is_walking : bool = true
@export var is_jumping : bool = true
@export var is_dash : bool = true #dash not yet created




func change_state(newState):
	state = newState

func _physics_process(delta):
	match state:
		States.IDLE:
			idle()
		States.WALKING:
			walking()
		States.JUMPING:
			jumping()
		States.DASH:
			dash()




func idle():
	print("Idle")
	is_idle = true
	is_walking = false
	is_jumping = false
	
	if is_idle == true:
		if Input.is_action_pressed("Left") or Input.is_action_pressed("Right"):
			change_state(States.WALKING)
			is_idle = false
			is_walking = true
			is_jumping = false
		if Input.is_action_just_pressed("Jump"):
			change_state(States.JUMPING)
			is_idle = false
			is_walking = false
			is_jumping = true


func walking():
	print("Walking")
	is_idle = false
	is_walking = true
	is_jumping = false
	
	if is_walking == true:
		if Input.is_action_just_pressed("Jump"):
			change_state(States.JUMPING)
			is_idle = false
			is_walking = false
			is_jumping = true
		if Input.is_action_just_released("Left") or Input.is_action_just_released("Right"):
			change_state(States.IDLE)
			is_idle = true
			is_walking = false
			is_jumping = false


func jumping():
	print("Jumping")
	is_idle = false
	is_walking = false
	is_jumping = true
	
	if is_jumping == true:
		if Input.is_action_just_released("Jump"):
			change_state(States.WALKING)
			is_idle = true
			is_walking = false
			is_jumping = false


func dash():
	pass
