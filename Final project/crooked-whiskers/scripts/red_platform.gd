extends AnimatableBody2D

@export var movement_offset: Vector2 = Vector2.ZERO
@export var move_duration: float = 0
@onready var moving: AudioStreamPlayer2D = $moving


var start_position: Vector2

func _ready() -> void:
	start_position = position

func move_down() -> void:
	moving.play()
	var target_position = start_position + movement_offset
	var tween = create_tween()
	tween.tween_property(self, "position", target_position, move_duration)
	await tween.finished
	moving.stop()
	
func move_up() -> void:
	moving.play()
	var tween = create_tween()
	tween.tween_property(self, "position", start_position, move_duration)
	await tween.finished
	moving.stop()
