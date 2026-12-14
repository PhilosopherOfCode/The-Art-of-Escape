extends Node2D

var markers = []

func _ready() -> void:
	markers = get_tree().get_nodes_in_group("Markers")


func sdanger(wallp) -> void:
	for marker in markers:
		var distance = marker.global_position.distance_to(wallp)

		var danger = 0.0

		if distance <= 50:
			danger = 1.0
		elif distance <= 100:
			danger = 0.7
		elif distance <= 150:
			danger = 0.4
		elif distance <= 200:
			danger = 0.1

		marker.dv += danger
func target(sprinter):
	var sorted = markers.duplicate()
	sorted.sort_custom(func(a, b): return a.dv < b.dv)
	var map = sprinter.get_world_2d().navigation_map
	for m in sorted:
		if m.global_position.distance_to(sprinter.global_position) < 300:
			continue
		var path = NavigationServer2D.map_get_path(map, sprinter.global_position, m.global_position, true)
		if path.size() > 0 and path[-1].distance_to(m.global_position) < 10.0:
			return m
	return null
		
			
