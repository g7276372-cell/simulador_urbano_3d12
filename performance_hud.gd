extends Label

func _process(delta):
	var fps = Engine.get_frames_per_second()
	var speed = get_parent().get_parent().linear_velocity.length()
	text = "FPS: %.1f\nVelocidade: %.1f km/h" % [fps, speed * 3.6]
