extends Node2D


func _ready() -> void:
	$AnimationPlayer.play('Fade')
	$AudioStreamPlayer2D.play()

	$Button.pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
	$AudioStreamPlayer2D.stop()

	$AnimationPlayer.play_backwards("Fade")
	
	$Timer.start()
	await $Timer.timeout
	get_tree().change_scene_to_file('res://Scenes/story.tscn')
