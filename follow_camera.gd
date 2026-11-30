extends Camera3D

@export var follow_smooth: float = 6.0
@export var look_smooth: float = 8.0

var target_pos: Vector3
var target_basis: Basis

func _process(delta):
	var parent = get_parent()
	target_pos = parent.transform.origin + Vector3(0, 1.4, -3.2)
	target_basis = parent.transform.basis

	transform.origin = transform.origin.lerp(target_pos, follow_smooth * delta)
	transform.basis = transform.basis.slerp(target_basis, look_smooth * delta)
