extends CanvasLayer

@onready var level_complete: AudioStreamPlayer2D = $level_complete


func show_completion() -> void:
	$CompletionScreen.show()
	level_complete.play()
