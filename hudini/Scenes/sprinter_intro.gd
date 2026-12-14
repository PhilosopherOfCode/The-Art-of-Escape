extends Node2D


# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	$Button.pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
	$ColorRect.z_index = 10
	$AnimationPlayer.play("fade")
	$Timer.start()
	await $Timer.timeout
	get_tree().change_scene_to_file("res://Scenes/Levels/level_1.tscn")
