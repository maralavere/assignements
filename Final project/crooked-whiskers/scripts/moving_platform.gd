extends AnimatableBody2D

@onready var moving: AudioStreamPlayer2D = $moving

func _ready() -> void:
	moving.play()
