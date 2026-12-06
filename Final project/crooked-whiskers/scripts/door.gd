extends Area2D

signal level_completed

var door_open: bool = false
var big_kitty_inside: bool = false
var small_kitty_inside: bool = false

@onready var door_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var unlock_audio: AudioStreamPlayer2D = $lock
@onready var open_door: AudioStreamPlayer2D = $door


func lock_count(key_count: int) -> void:
	unlock_audio.play()
	
	if key_count == 0:
		door_sprite.play("three_locks")
	elif key_count == 1:
		door_sprite.play("two_locks")
	elif key_count == 2:
		door_sprite.play("one_lock")
	elif key_count == 3:
		open_door.play()
		door_sprite.play("opening")



func _on_animated_sprite_2d_animation_finished() -> void:
	if door_sprite.animation == "opening":
		door_open = true
	level_complete()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Big Kitty":
		big_kitty_inside = true
	if body.name == "Small Kitty":
		small_kitty_inside = true
	level_complete()


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Big Kitty":
		big_kitty_inside = false
	if body.name == "Small Kitty":
		small_kitty_inside = false
	level_complete()


func level_complete() -> void:
	if door_open and big_kitty_inside and small_kitty_inside:
		level_completed.emit()
	
