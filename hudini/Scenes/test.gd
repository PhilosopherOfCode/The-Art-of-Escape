extends Node2D

var wall = preload("res://Scenes/wall.tscn")
var preview = preload("res://Scenes/wall_p.tscn")

var current_preview

func _ready():
	current_preview = preview.instantiate()
	add_child(current_preview)

func goal():
	var tar = $MarkerManager.target()
	$Sprinter.goal = tar
	$Sprinter.retarg()
func _process(delta):
	if Input.is_action_just_pressed("click"):
		if current_preview.can_place:
			$AudioStreamPlayer2D.play()
			var new_wall = wall.instantiate()
			add_child(new_wall)

			new_wall.global_position = current_preview.global_position
			new_wall.global_rotation = current_preview.global_rotation

			new_wall.add_to_group("placed_walls")
			
			$MarkerManager.sdanger(new_wall.global_position)
			$NavigationRegion2D.bake_navigation_polygon()
			goal()
