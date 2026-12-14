extends Area2D

var can_place = false
@onready var parent = get_parent()

func _process(delta):
	global_position = get_global_mouse_position()

	can_place = true
	if Input.is_action_pressed("rclick"):
		rotation_degrees += 5

	for body in get_overlapping_bodies():
		

		if body.is_in_group("Obstacles") or body.is_in_group("placed_walls"):
			can_place = false

	if can_place and parent.pc >0 :
		$Sprite2D.modulate = Color.GREEN
	else:
		$Sprite2D.modulate = Color.RED
