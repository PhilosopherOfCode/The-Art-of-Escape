extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("Something collided: ", body.name)

	if body.is_in_group("Obstacles"):
		print("Obstacle detected! Deleting wall.")
		get_parent().queue_free()
