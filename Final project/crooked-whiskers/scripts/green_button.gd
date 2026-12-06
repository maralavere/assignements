extends StaticBody2D

signal green_platform_down
signal green_platform_up

@onready var green_button_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var button: AudioStreamPlayer2D = $button


var green_is_pressed: bool = false

func _on_detection_body_entered(_body: Node2D) -> void:
	if not green_is_pressed:
		button.play()
		green_button_sprite.play("pressed")
		green_is_pressed = true

func _on_detection_body_exited(_body: Node2D) -> void:
	if green_is_pressed:
		button.play()
		green_button_sprite.play_backwards("pressed")
		green_is_pressed = false



func _on_animated_sprite_2d_animation_finished() -> void:
	if green_button_sprite.animation == "pressed":
		if green_is_pressed:
			green_platform_up.emit()
		else:
			green_platform_down.emit()
