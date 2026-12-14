extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play('Fade')
	$Timer.start()
	await $Timer.timeout
	$AnimationPlayer.play_backwards('Fade')
	$Timer.start()
	await $Timer.timeout	
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
