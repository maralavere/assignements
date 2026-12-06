extends RigidBody2D

@onready var pushing: AudioStreamPlayer2D = $pushing


func _process(_delta: float) -> void:
	if linear_velocity.length() > 1:
		if not pushing.playing:
			pushing.play()
	else:
		if pushing.playing:
			pushing.stop()
