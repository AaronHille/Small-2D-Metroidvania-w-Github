extends Node

class_name states

enum States {IDLE, WALKING, JUMPING, DASH} #holds all of the states

var state = States.IDLE
@export var idle_script := Script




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
	if Input.is_action_pressed("Left") or Input.is_action_pressed("Right"):
		change_state(States.WALKING)
	if Input.is_action_just_pressed("Jump"):
		change_state(States.JUMPING)


func walking():
	print("Walking")
	if Input.is_action_just_pressed("Jump"):
		change_state(States.JUMPING)
	if Input.is_action_just_released("Left") or Input.is_action_just_released("Right"):
		change_state(States.IDLE)


func jumping():
	print("Jumping")
	if Input.is_action_just_released("Jump"):
		change_state(States.WALKING)


func dash():
	pass
