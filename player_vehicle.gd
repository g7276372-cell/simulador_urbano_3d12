extends RigidBody3D

@onready var input_router = get_node("/root/InputRouter")

var torque: float = 1800.0
var steer_angle_max: float = 0.45
var steer_speed: float = 3.0
var drag: float = 0.32
var grip: float = 4.8

var current_steer: float = 0.0

func _physics_process(delta):
	var forward = input_router.forward
	var steer_input = input_router.steer
	var handbrake = input_router.handbrake

	current_steer = move_toward(current_steer, steer_input * steer_angle_max, steer_speed * delta)

	var forward_dir = -transform.basis.z
	apply_central_force(forward_dir * forward * torque)

	var velocity_flat = Vector3(linear_velocity.x, 0, linear_velocity.z)
	var side_dir = transform.basis.x
	var side_speed = velocity_flat.dot(side_dir)
	apply_central_force(-side_dir * side_speed * grip)

	apply_central_force(-linear_velocity * drag)

	if handbrake:
		apply_central_force(-linear_velocity * 4.0)

	if Input.is_action_just_pressed("reset_car"):
		linear_velocity = Vector3.ZERO
		angular_velocity = Vector3.ZERO
		transform.origin = Vector3(0, 0.5, 0)
