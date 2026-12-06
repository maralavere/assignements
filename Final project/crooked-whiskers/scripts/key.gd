extends Area2D

signal collected

@onready var meow_small: AudioStreamPlayer2D = $meow_small
@onready var meow_big: AudioStreamPlayer2D = $meow_big


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Big Kitty":
		hide()
		meow_big.play()
		await meow_big.finished
	elif body.name == "Small Kitty":
		hide()
		meow_small.play()
		await meow_small.finished
	collected.emit()
	queue_free()
	
