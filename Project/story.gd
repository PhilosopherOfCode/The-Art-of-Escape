extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play('fade')
	$Timer2.start()

	await $Timer2.timeout
	$AnimationPlayer.play("type")
	$AudioStreamPlayer2D.play()
	$Timer.start()
	await $Timer.timeout
	$AnimationPlayer.play_backwards("fade")
	$Timer2.start()
	await $Timer2.timeout	
	get_tree().change_scene_to_file("res://Scenes/htp.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
