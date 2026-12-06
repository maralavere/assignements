extends Node2D

@onready var music: AudioStreamPlayer2D = $music


var collected_keys: int = 0


func _ready() -> void:
	music.play()

func _on_key_collected() -> void:
	collected_keys += 1
	$door.lock_count(collected_keys)

func _on_red_button_red_platform_down() -> void:
	$red/red_platform.move_down()


func _on_red_button_red_platform_up() -> void:
	$red/red_platform.move_up()


func _on_green_button_green_platform_up() -> void:
	$green/green_platform.move_up()


func _on_green_button_green_platform_down() -> void:
	$green/green_platform.move_down()


func _on_door_level_completed() -> void:
	music.stop()
	$GameUI.show_completion()
	get_tree().paused = true


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
