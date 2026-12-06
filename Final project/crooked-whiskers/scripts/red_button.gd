extends StaticBody2D

signal red_platform_down
signal red_platform_up

@onready var red_button_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var button: AudioStreamPlayer2D = $button


var is_pressed: bool = false

func _on_detection_body_entered(body: Node2D) -> void:
	if body.name == "Big Kitty" and not is_pressed:
		button.play()
		red_button_sprite.play("pressed")
		is_pressed = true
		
		

func _on_detection_body_exited(body: Node2D) -> void:
	if body.name == "Big Kitty" and is_pressed:
		button.play()
		red_button_sprite.play_backwards("pressed")
		is_pressed = false



func _on_animated_sprite_2d_animation_finished() -> void:
	if red_button_sprite.animation == "pressed":
		if is_pressed:
			red_platform_down.emit()
		else:
			red_platform_up.emit()
